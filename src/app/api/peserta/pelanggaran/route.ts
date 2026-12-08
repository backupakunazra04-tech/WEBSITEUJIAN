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
    if (!session || session.role !== 'PESERTA' || typeof session.userId !== 'string' || !session.userId) {
      return NextResponse.json({ error: 'Akses ditolak.' }, { status: 403 })
    }

    let body: unknown
    try {
      body = await request.json()
    } catch {
      return NextResponse.json({ error: 'Format permintaan tidak valid.' }, { status: 400 })
    }

    if (!body || typeof body !== 'object') {
      return NextResponse.json({ error: 'Data pelanggaran tidak valid.' }, { status: 400 })
    }

    const { participantId, scheduleId, tipe, detail } = body as {
      participantId?: unknown
      scheduleId?: unknown
      tipe?: unknown
      detail?: unknown
    }

    if (
      typeof participantId !== 'string' || !participantId.trim() ||
      typeof scheduleId !== 'string' || !scheduleId.trim() ||
      typeof tipe !== 'string' || !Object.values(ViolationType).includes(tipe as ViolationType)
    ) {
      return NextResponse.json({ error: 'Data pelanggaran tidak valid.' }, { status: 400 })
    }

    const normalizedParticipantId = participantId.trim()
    const normalizedScheduleId = scheduleId.trim()
    const detailText = typeof detail === 'string' ? detail.trim() : null

    // ✅ LOGIKA LEVEL BARU
    let level: ViolationLevel = ViolationLevel.PELANGGARAN

    if (tipe === ViolationType.KEMBALI_KE_TAB) {
      level = ViolationLevel.PERINGATAN
    } else if (tipe === ViolationType.PINDAH_TAB) {
      // Jika detail mengandung "singkat" atau durasi < 10 detik, jadikan PERINGATAN
      if (detailText && detailText.toLowerCase().includes('singkat')) {
        level = ViolationLevel.PERINGATAN
      } else {
        level = ViolationLevel.PELANGGARAN
      }
    }

    const result = await prisma.$transaction(async (tx) => {
      // ✅ Izinkan status SEDANG_UJIAN dan DIHENTIKAN
      const lockedParticipant = await tx.$queryRaw<{ id: string }[]>`
        SELECT "id"
        FROM "ExamParticipant"
        WHERE
          "id" = ${normalizedParticipantId}
          AND "userId" = ${session.userId}
          AND "scheduleId" = ${normalizedScheduleId}
          AND "status" IN ('SEDANG_UJIAN', 'DIHENTIKAN')
        FOR UPDATE
      `

      if (lockedParticipant.length === 0) {
        return { type: 'NOT_ACTIVE' as const }
      }

      await tx.violation.create({
        data: {
          participantId: normalizedParticipantId,
          scheduleId: normalizedScheduleId,
          tipe: tipe as ViolationType,
          level,
          detail: detailText,
        },
      })

      // Jika peringatan, tidak perlu cek batas
      if (level === ViolationLevel.PERINGATAN) {
        return { type: 'SUCCESS' as const, status: 'SEDANG_UJIAN' }
      }

      // Jika pelanggaran serius, cek total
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

      const batasPelanggaran = setting?.maxPelanggaran ?? 5

      // Hanya hentikan jika status masih SEDANG_UJIAN dan total >= batas
      if (totalPelanggaran >= batasPelanggaran) {
        await tx.examParticipant.updateMany({
          where: {
            id: normalizedParticipantId,
            userId: session.userId,
            scheduleId: normalizedScheduleId,
            status: 'SEDANG_UJIAN', // Hanya hentikan jika masih aktif
          },
          data: { status: 'DIHENTIKAN' },
        })

        return {
          type: 'STOPPED' as const,
          status: 'DIHENTIKAN',
          totalPelanggaran,
          message: `Ujian dihentikan otomatis karena mencapai ${batasPelanggaran} pelanggaran. Pelanggaran terakhir: ${detailText || tipe}`,
        }
      }

      return { type: 'SUCCESS' as const, status: 'SEDANG_UJIAN', totalPelanggaran }
    }, { maxWait: 10000, timeout: 20000 })

    if (result.type === 'NOT_ACTIVE') {
      return NextResponse.json({ error: 'Peserta tidak ditemukan atau ujian sudah tidak aktif.' }, { status: 403, headers: { 'Cache-Control': 'no-store' } })
    }

    return NextResponse.json(result, { headers: { 'Cache-Control': 'no-store' } })
  } catch (error) {
    console.error('Catat pelanggaran error:', error)
    return NextResponse.json({ error: 'Gagal mencatat pelanggaran.' }, { status: 500 })
  }
}