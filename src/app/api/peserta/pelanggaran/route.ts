
import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'
import {
  ViolationType,
  ViolationLevel,
} from '@/generated/prisma/client'

export async function POST(request: Request) {
  try {
    const session = await getSession()

    if (
      !session ||
      session.role !== 'PESERTA' ||
      typeof session.userId !== 'string' ||
      !session.userId
    ) {
      return NextResponse.json(
        { error: 'Akses ditolak.' },
        { status: 403 }
      )
    }

    let body: unknown

    try {
      body = await request.json()
    } catch {
      return NextResponse.json(
        { error: 'Format permintaan tidak valid.' },
        { status: 400 }
      )
    }

    if (!body || typeof body !== 'object') {
      return NextResponse.json(
        { error: 'Data pelanggaran tidak valid.' },
        { status: 400 }
      )
    }

    const {
      participantId,
      scheduleId,
      tipe,
    } = body as {
      participantId?: unknown
      scheduleId?: unknown
      tipe?: unknown
      level?: unknown
    }

    if (
      typeof participantId !== 'string' ||
      !participantId.trim() ||
      typeof scheduleId !== 'string' ||
      !scheduleId.trim() ||
      typeof tipe !== 'string' ||
      !Object.values(ViolationType).includes(
        tipe as ViolationType
      )
    ) {
      return NextResponse.json(
        { error: 'Data pelanggaran tidak valid.' },
        { status: 400 }
      )
    }

    const normalizedParticipantId = participantId.trim()
    const normalizedScheduleId = scheduleId.trim()

    // Server menentukan level. Nilai level dari browser diabaikan.
    // Kembali ke tab hanya dicatat sebagai peringatan,
    // bukan pelanggaran kedua untuk kejadian yang sama.
    const level: ViolationLevel =
      tipe === ViolationType.KEMBALI_KE_TAB
        ? ViolationLevel.PERINGATAN
        : ViolationLevel.PELANGGARAN

    const result = await prisma.$transaction(
      async (tx) => {
        // Kunci baris peserta agar pencatatan dan
        // penghitungan pelanggaran berjalan berurutan.
        const lockedParticipant = await tx.$queryRaw<
          { id: string }[]
        >`
          SELECT "id"
          FROM "ExamParticipant"
          WHERE
            "id" = ${normalizedParticipantId}
            AND "userId" = ${session.userId}
            AND "scheduleId" = ${normalizedScheduleId}
            AND "status" = 'SEDANG_UJIAN'
          FOR UPDATE
        `

        if (lockedParticipant.length === 0) {
          return {
            type: 'NOT_ACTIVE' as const,
          }
        }

        await tx.violation.create({
          data: {
            participantId: normalizedParticipantId,
            scheduleId: normalizedScheduleId,
            tipe: tipe as ViolationType,
            level,
          },
        })

        // Kembali ke tab tidak menambah jumlah pelanggaran.
        if (level === ViolationLevel.PERINGATAN) {
          return {
            type: 'SUCCESS' as const,
            status: 'SEDANG_UJIAN',
          }
        }

        const totalPelanggaran = await tx.violation.count({
          where: {
            participantId: normalizedParticipantId,
            level: ViolationLevel.PELANGGARAN,
          },
        })

        const setting = await tx.setting.findUnique({
          where: { id: 'global' },
          select: { maxPelanggaran: true },
        })

        const batasPelanggaran =
          setting?.maxPelanggaran ?? 2

        if (totalPelanggaran >= batasPelanggaran) {
          await tx.examParticipant.updateMany({
            where: {
              id: normalizedParticipantId,
              userId: session.userId,
              scheduleId: normalizedScheduleId,
              status: 'SEDANG_UJIAN',
            },
            data: {
              status: 'DIHENTIKAN',
              // Jangan mengisi waktuSelesai.
              // Peserta belum benar-benar menyelesaikan ujian.
            },
          })

          return {
            type: 'STOPPED' as const,
            status: 'DIHENTIKAN',
            totalPelanggaran,
            message:
              `Ujian dihentikan otomatis karena mencapai ${batasPelanggaran} pelanggaran.`,
          }
        }

        return {
          type: 'SUCCESS' as const,
          status: 'SEDANG_UJIAN',
          totalPelanggaran,
        }
      },
      {
        maxWait: 10000,
        timeout: 20000,
      }
    )

    if (result.type === 'NOT_ACTIVE') {
      return NextResponse.json(
        {
          error:
            'Peserta tidak ditemukan atau ujian sudah tidak aktif.',
        },
        {
          status: 403,
          headers: { 'Cache-Control': 'no-store' },
        }
      )
    }

    return NextResponse.json(result, {
      headers: { 'Cache-Control': 'no-store' },
    })
  } catch (error) {
    console.error('Catat pelanggaran error:', error)

    return NextResponse.json(
      { error: 'Gagal mencatat pelanggaran.' },
      { status: 500 }
    )
  }
}
