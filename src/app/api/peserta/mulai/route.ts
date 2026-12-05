
import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'
import { seededShuffle } from '@/lib/shuffle'

const participantSelect = {
  id: true,
  status: true,
  seedAcak: true,
  answers: {
    select: {
      questionId: true,
      jawaban: true,
      updatedAt: true,
    },
  },
} as const

export async function POST(request: Request) {
  try {
    // 1. Validasi sesi peserta
    const session = await getSession()

    if (
      !session ||
      session.role !== 'PESERTA' ||
      typeof session.userId !== 'string' ||
      !session.userId
    ) {
      return NextResponse.json(
        { error: 'Akses ditolak. Sesi login tidak valid.' },
        { status: 403 }
      )
    }

    // 2. Validasi input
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
        { error: 'Data permintaan tidak valid.' },
        { status: 400 }
      )
    }

    const { scheduleId, token } = body as {
      scheduleId?: unknown
      token?: unknown
    }

    if (
      typeof scheduleId !== 'string' ||
      !scheduleId.trim() ||
      typeof token !== 'string' ||
      !token.trim()
    ) {
      return NextResponse.json(
        { error: 'ID jadwal dan token ujian wajib diisi.' },
        { status: 400 }
      )
    }

    const normalizedScheduleId = scheduleId.trim()
    const normalizedToken = token.trim().toUpperCase()

    // 3. Validasi jadwal dan kepesertaan dalam satu transaksi.
    // FOR SHARE memungkinkan beberapa peserta memulai bersamaan,
    // tetapi menahan perubahan status jadwal sampai transaksi selesai.
    const result = await prisma.$transaction(
      async (tx) => {
        await tx.$queryRaw`
          SELECT "id"
          FROM "ExamSchedule"
          WHERE "id" = ${normalizedScheduleId}
          FOR SHARE
        `

        const schedule = await tx.examSchedule.findUnique({
          where: { id: normalizedScheduleId },
          select: {
            id: true,
            token: true,
            tokenDirilis: true,
            status: true,
            waktuMulai: true,
            waktuSelesai: true,
          },
        })

        if (!schedule) {
          return { type: 'NOT_FOUND' as const }
        }

        // 4. Jadwal wajib aktif dan token wajib dirilis
        if (
          schedule.status !== 'AKTIF' ||
          !schedule.tokenDirilis
        ) {
          return { type: 'NOT_ACTIVE' as const }
        }

        // 5. Validasi token
        if (
          schedule.token.toUpperCase() !== normalizedToken
        ) {
          return { type: 'INVALID_TOKEN' as const }
        }

        // 6. Validasi waktu ujian
        const now = new Date()

        if (
          now < schedule.waktuMulai ||
          now > schedule.waktuSelesai
        ) {
          return { type: 'INVALID_TIME' as const }
        }

        // 7. Buat kepesertaan jika belum ada.
        // skipDuplicates mencegah error ketika dua request
        // peserta yang sama masuk secara bersamaan.
        await tx.examParticipant.createMany({
          data: [
            {
              userId: session.userId,
              scheduleId: normalizedScheduleId,
              status: 'SEDANG_UJIAN',
              waktuMulai: now,
              seedAcak: session.userId,
            },
          ],
          skipDuplicates: true,
        })

        let participant = await tx.examParticipant.findUnique({
          where: {
            userId_scheduleId: {
              userId: session.userId,
              scheduleId: normalizedScheduleId,
            },
          },
          select: participantSelect,
        })

        if (!participant) {
          return { type: 'PARTICIPANT_NOT_FOUND' as const }
        }

        // 8. Tolak peserta yang sudah selesai atau dihentikan
        if (participant.status === 'SELESAI') {
          return { type: 'ALREADY_FINISHED' as const }
        }

        if (participant.status === 'DIHENTIKAN') {
          return { type: 'STOPPED' as const }
        }

        // 9. Aktifkan peserta yang belum mulai
        if (participant.status === 'BELUM_MULAI') {
          const updated = await tx.examParticipant.updateMany({
            where: {
              id: participant.id,
              status: 'BELUM_MULAI',
            },
            data: {
              status: 'SEDANG_UJIAN',
              waktuMulai: now,
            },
          })

          if (updated.count !== 1) {
            participant = await tx.examParticipant.findUnique({
              where: { id: participant.id },
              select: participantSelect,
            })

            if (!participant) {
              return { type: 'PARTICIPANT_NOT_FOUND' as const }
            }
          } else {
            participant = await tx.examParticipant.findUnique({
              where: { id: participant.id },
              select: participantSelect,
            })
          }
        }

        if (!participant) {
          return { type: 'PARTICIPANT_NOT_FOUND' as const }
        }

        if (participant.status === 'SELESAI') {
          return { type: 'ALREADY_FINISHED' as const }
        }

        if (participant.status === 'DIHENTIKAN') {
          return { type: 'STOPPED' as const }
        }

        if (participant.status !== 'SEDANG_UJIAN') {
          return { type: 'INVALID_PARTICIPANT_STATUS' as const }
        }

        return {
          type: 'SUCCESS' as const,
          participant,
          waktuSelesai: schedule.waktuSelesai,
        }
      },
      {
        maxWait: 10000,
        timeout: 20000,
      }
    )

    // 10. Tangani hasil validasi
    if (result.type === 'NOT_FOUND') {
      return NextResponse.json(
        { error: 'Jadwal ujian tidak ditemukan.' },
        { status: 404 }
      )
    }

    if (result.type === 'NOT_ACTIVE') {
      return NextResponse.json(
        { error: 'Jadwal ujian belum diaktifkan atau sudah dihentikan oleh Proktor.' },
        { status: 403 }
      )
    }

    if (result.type === 'INVALID_TOKEN') {
      return NextResponse.json(
        { error: 'Token yang Anda masukkan salah.' },
        { status: 400 }
      )
    }

    if (result.type === 'INVALID_TIME') {
      return NextResponse.json(
        { error: 'Waktu ujian belum dimulai atau sudah berakhir.' },
        { status: 400 }
      )
    }

    if (result.type === 'ALREADY_FINISHED') {
      return NextResponse.json(
        { error: 'Anda sudah menyelesaikan ujian ini.' },
        { status: 400 }
      )
    }

    if (result.type === 'STOPPED') {
      return NextResponse.json(
        {
          error: 'Ujian Anda dihentikan karena pelanggaran. Hubungi Proktor.',
        },
        { status: 403 }
      )
    }

    if (result.type === 'PARTICIPANT_NOT_FOUND') {
      return NextResponse.json(
        { error: 'Data kepesertaan ujian tidak ditemukan.' },
        { status: 404 }
      )
    }

    if (result.type === 'INVALID_PARTICIPANT_STATUS') {
      return NextResponse.json(
        { error: 'Status ujian tidak valid. Silakan hubungi Proktor.' },
        { status: 403 }
      )
    }

    // 11. Ambil soal setelah transaksi selesai
    const questions = await prisma.question.findMany({
      where: {
        scheduleId: normalizedScheduleId,
      },
      select: {
        id: true,
        tipe: true,
        stimulus: true,
        teks: true,
        gambarUrl: true,
        poin: true,
        options: {
          select: {
            id: true,
            teks: true,
            gambarUrl: true,
          },
        },
      },
    })

    // 12. Acak soal dan opsi secara konsisten
    const shuffledQuestions = seededShuffle(
      questions,
      result.participant.seedAcak
    )

    const safeQuestions = shuffledQuestions.map((question) => ({
      id: question.id,
      tipe: question.tipe,
      stimulus: question.stimulus,
      teks: question.teks,
      gambarUrl: question.gambarUrl,
      poin: question.poin,
      options: seededShuffle(
        question.options,
        result.participant.seedAcak + question.id
      ).map((option) => ({
        id: option.id,
        teks: option.teks,
        gambarUrl: option.gambarUrl,
      })),
    }))

    // 13. Kirim data ujian
    return NextResponse.json(
      {
        success: true,
        participantId: result.participant.id,
        questions: safeQuestions,
        waktuSelesai: result.waktuSelesai,
        jawabanLama: result.participant.answers,
      },
      {
        headers: {
          'Cache-Control': 'no-store',
        },
      }
    )
  } catch (error) {
    console.error('Fatal Mulai Ujian Error:', error)

    return NextResponse.json(
      {
        error:
          'Terjadi kesalahan sistem atau server sedang sibuk. Silakan coba kembali.',
      },
      { status: 500 }
    )
  }
}
