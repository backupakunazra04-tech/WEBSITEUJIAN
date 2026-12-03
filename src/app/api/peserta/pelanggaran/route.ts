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
      typeof session.userId !== 'string'
    ) {
      return NextResponse.json(
        { error: 'Akses ditolak' },
        { status: 403 }
      )
    }

    const body = await request.json()

    const { participantId, scheduleId, tipe, level } = body

    // Validasi data dari browser.
    if (
      typeof participantId !== 'string' ||
      typeof scheduleId !== 'string' ||
      typeof tipe !== 'string' ||
      typeof level !== 'string' ||
      !Object.values(ViolationType).includes(tipe as ViolationType) ||
      !Object.values(ViolationLevel).includes(level as ViolationLevel)
    ) {
      return NextResponse.json(
        { error: 'Data pelanggaran tidak valid' },
        { status: 400 }
      )
    }

    const result = await prisma.$transaction(async (tx) => {
      // Kunci baris peserta agar pencatatan pelanggaran
      // untuk peserta yang sama berjalan bergantian.
      const lockedParticipant = await tx.$queryRaw<
        { id: string }[]
      >`
        SELECT "id"
        FROM "ExamParticipant"
        WHERE
          "id" = ${participantId}
          AND "userId" = ${session.userId}
          AND "scheduleId" = ${scheduleId}
          AND "status" = 'SEDANG_UJIAN'
        FOR UPDATE
      `

      if (lockedParticipant.length === 0) {
        return {
          error: 'Peserta tidak ditemukan atau ujian sudah tidak aktif.',
          statusCode: 403,
        }
      }

      // Simpan pelanggaran.
      await tx.violation.create({
        data: {
          participantId,
          scheduleId,
          tipe: tipe as ViolationType,
          level: level as ViolationLevel,
        },
      })

      // Jika bukan pelanggaran utama, tidak perlu menghitung batas.
      if (level !== 'PELANGGARAN') {
        return {
          success: true,
          status: 'SEDANG_UJIAN',
        }
      }

      // Hitung total pelanggaran setelah pencatatan.
      const totalPelanggaran = await tx.violation.count({
        where: {
          participantId,
          level: 'PELANGGARAN',
        },
      })

      // Ambil batas pelanggaran.
      const setting = await tx.setting.findUnique({
        where: { id: 'global' },
        select: { maxPelanggaran: true },
      })

      const batasPelanggaran = setting?.maxPelanggaran ?? 2

      // Hentikan ujian jika batas tercapai.
      if (totalPelanggaran >= batasPelanggaran) {
        await tx.examParticipant.updateMany({
          where: {
            id: participantId,
            userId: session.userId,
            scheduleId,
            status: 'SEDANG_UJIAN',
          },
          data: {
            status: 'DIHENTIKAN',
            waktuSelesai: new Date(),
          },
        })

        return {
          success: true,
          status: 'DIHENTIKAN',
          totalPelanggaran,
          message: `Ujian dihentikan otomatis karena mencapai ${batasPelanggaran} pelanggaran.`,
        }
      }

      return {
        success: true,
        status: 'SEDANG_UJIAN',
        totalPelanggaran,
      }
    })

    if ('error' in result) {
      return NextResponse.json(
        { error: result.error },
        { status: result.statusCode }
      )
    }

    return NextResponse.json(result)
  } catch (error) {
    console.error('Catat pelanggaran error:', error)

    return NextResponse.json(
      { error: 'Gagal mencatat pelanggaran' },
      { status: 500 }
    )
  }
}
