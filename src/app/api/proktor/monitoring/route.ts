import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'

export async function GET() {
  try {
    const session = await getSession()

    if (
      !session ||
      session.role !== 'PROKTOR' ||
      typeof session.userId !== 'string' ||
      !session.userId
    ) {
      return NextResponse.json(
        { error: 'Akses ditolak' },
        {
          status: 403,
          headers: { 'Cache-Control': 'no-store' },
        }
      )
    }

    const participants = await prisma.examParticipant.findMany({
      where: {
        status: {
          in: ['SEDANG_UJIAN', 'SELESAI', 'DIHENTIKAN'],
        },
        schedule: {
          is: {
            status: 'AKTIF',
          },
        },
      },
      select: {
        id: true,
        status: true,
        waktuMulai: true,
        waktuSelesai: true,
        user: {
          select: {
            nama: true,
            username: true,
            gradeLevel: true,
          },
        },
        schedule: {
          select: {
            id: true,
            gradeLevel: true,
            subject: {
              select: {
                nama: true,
              },
            },
          },
        },
        // ✅ Ambil detail pelanggaran terakhir
        violations: {
          orderBy: { createdAt: 'desc' },
          take: 1,
          select: { detail: true, tipe: true },
        },
      },
      orderBy: [
        { status: 'asc' },
        { user: { gradeLevel: 'asc' } },
        { user: { nama: 'asc' } },
      ],
    })

    const participantIds = participants.map((p) => p.id)

    const violationCounts =
      participantIds.length > 0
        ? await prisma.violation.groupBy({
            by: ['participantId'],
            where: {
              participantId: { in: participantIds },
              level: 'PELANGGARAN',
            },
            _count: { _all: true },
          })
        : []

    const countMap = new Map(
      violationCounts.map((item) => [
        item.participantId,
        item._count._all,
      ])
    )

    const result = participants.map((participant) => {
      // Ambil detail terakhir dari array violations (jika ada)
      const lastViolation = participant.violations[0]
      
      return {
        ...participant,
        totalPelanggaran: countMap.get(participant.id) ?? 0,
        lastViolationDetail: lastViolation?.detail || lastViolation?.tipe || null, // ✅ Tambahan
      }
    })

    return NextResponse.json(
      {
        success: true,
        participants: result,
      },
      {
        headers: {
          'Cache-Control': 'no-store, max-age=0',
        },
      }
    )
  } catch (error) {
    console.error('Monitoring proktor error:', error)
    return NextResponse.json(
      { error: 'Gagal mengambil data monitoring' },
      {
        status: 500,
        headers: { 'Cache-Control': 'no-store' },
      }
    )
  }
}