
import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'

export async function GET() {
  try {
    const session = await getSession()

    if (
      !session ||
      session.role !== 'PROKTOR' ||
      typeof session.userId !== 'string'
    ) {
      return NextResponse.json(
        { error: 'Akses ditolak' },
        {
          status: 403,
          headers: { 'Cache-Control': 'no-store' },
        }
      )
    }

    // Ambil peserta yang sudah mulai ujian.
    const participants = await prisma.examParticipant.findMany({
      where: {
        status: {
          in: ['SEDANG_UJIAN', 'SELESAI', 'DIHENTIKAN'],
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
      },
      orderBy: [
        { status: 'asc' },
        { user: { gradeLevel: 'asc' } },
        { user: { nama: 'asc' } },
      ],
    })

    // Hitung jumlah pelanggaran langsung di database.
    const participantIds = participants.map(
      (participant) => participant.id
    )

    const violationCounts = participantIds.length > 0
      ? await prisma.violation.groupBy({
          by: ['participantId'],
          where: {
            participantId: {
              in: participantIds,
            },
            level: 'PELANGGARAN',
          },
          _count: {
            _all: true,
          },
        })
      : []

    const countMap = new Map(
      violationCounts.map((item) => [
        item.participantId,
        item._count._all,
      ])
    )

    const result = participants.map((participant) => ({
      ...participant,
      totalPelanggaran:
        countMap.get(participant.id) ?? 0,
    }))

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
