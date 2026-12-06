import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'

// ============================================================
// AUTOSAVE JAWABAN PESERTA
// ============================================================

export async function POST(request: Request) {
  try {
    const session = await getSession()

    if (
      !session ||
      session.role !== 'PESERTA' ||
      typeof session.userId !== 'string'
    ) {
      return NextResponse.json(
        { error: 'Akses ditolak.' },
        { status: 403 }
      )
    }

    const body = await request.json()
    const { participantId, questionId, jawaban } = body

    if (
      typeof participantId !== 'string' ||
      !participantId.trim() ||
      typeof questionId !== 'string' ||
      !questionId.trim() ||
      typeof jawaban !== 'string'
    ) {
      return NextResponse.json(
        { error: 'Data jawaban tidak valid.' },
        { status: 400 }
      )
    }

    const result = await prisma.$transaction(
      async (tx) => {
        // Kunci baris peserta agar autosave dan penyelesaian
        // ujian tidak berjalan bersamaan untuk peserta yang sama.
        const locked = await tx.$queryRaw<Array<{ id: string }>>`
          SELECT "id"
          FROM "ExamParticipant"
          WHERE "id" = ${participantId}
            AND "userId" = ${session.userId}
          FOR UPDATE
        `

        if (locked.length === 0) {
          return {
            success: false as const,
            error: 'Data kepesertaan ujian tidak ditemukan.',
            status: 404,
          }
        }

        // Periksa status setelah baris berhasil dikunci.
        const participant = await tx.examParticipant.findUnique({
          where: { id: participantId },
          select: {
            id: true,
            scheduleId: true,
            status: true,
            deadline: true, // ✅ Ambil deadline (Poin 2)
          },
        })

        if (!participant || participant.status !== 'SEDANG_UJIAN') {
          return {
            success: false as const,
            error: 'Ujian sudah selesai atau tidak sedang berlangsung.',
            status: 403,
          }
        }

        // ✅ POIN 2: Validasi Deadline di Server
        if (participant.deadline && new Date() > participant.deadline) {
          return {
            success: false as const,
            error: 'Waktu ujian telah habis. Jawaban tidak bisa disimpan.',
            status: 403,
          }
        }

        // Pastikan soal benar-benar berasal dari jadwal peserta.
        const question = await tx.question.findFirst({
          where: {
            id: questionId,
            scheduleId: participant.scheduleId,
          },
          select: { id: true },
        })

        if (!question) {
          return {
            success: false as const,
            error: 'Soal tidak ditemukan dalam jadwal ujian ini.',
            status: 404,
          }
        }

        // Simpan atau perbarui jawaban.
        await tx.answer.upsert({
          where: {
            participantId_questionId: {
              participantId,
              questionId,
            },
          },
          update: {
            jawaban,
          },
          create: {
            participantId,
            questionId,
            jawaban,
          },
        })

        return { success: true as const }
      },
      {
        maxWait: 10000,
        timeout: 20000,
      }
    )

    if (!result.success) {
      return NextResponse.json(
        { error: result.error },
        { status: result.status }
      )
    }

    return NextResponse.json(
      { success: true },
      {
        headers: {
          'Cache-Control': 'no-store',
        },
      }
    )
  } catch (error) {
    console.error('Autosave jawaban error:', error)

    return NextResponse.json(
      {
        error: 'Gagal menyimpan jawaban. Silakan coba kembali.',
      },
      { status: 500 }
    )
  }
}

// ============================================================
// SELESAI UJIAN DAN PENILAIAN OTOMATIS
// ============================================================

export async function PUT(request: Request) {
  try {
    const session = await getSession()

    if (
      !session ||
      session.role !== 'PESERTA' ||
      typeof session.userId !== 'string'
    ) {
      return NextResponse.json(
        { error: 'Akses ditolak.' },
        { status: 403 }
      )
    }

    const body = await request.json()
    const { participantId } = body

    if (
      typeof participantId !== 'string' ||
      !participantId.trim()
    ) {
      return NextResponse.json(
        { error: 'ID peserta tidak valid.' },
        { status: 400 }
      )
    }

    const result = await prisma.$transaction(
      async (tx) => {
        // Kunci baris peserta.
        // Jika autosave sedang berlangsung, proses ini menunggu.
        const locked = await tx.$queryRaw<Array<{ id: string }>>`
          SELECT "id"
          FROM "ExamParticipant"
          WHERE "id" = ${participantId}
            AND "userId" = ${session.userId}
          FOR UPDATE
        `

        if (locked.length === 0) {
          return { type: 'NOT_FOUND' as const }
        }

        const participant = await tx.examParticipant.findUnique({
          where: { id: participantId },
          select: {
            id: true,
            status: true,
            skor: true,
          },
        })

        if (!participant) {
          return { type: 'NOT_FOUND' as const }
        }

        // Jangan menghitung ulang jika sudah selesai.
        if (participant.status === 'SELESAI') {
          return {
            type: 'ALREADY_DONE' as const,
            skor: participant.skor ?? 0,
          }
        }

        if (participant.status !== 'SEDANG_UJIAN') {
          return { type: 'NOT_ACTIVE' as const }
        }

        // Ambil jawaban dan hanya kolom soal/opsi
        // yang diperlukan untuk penilaian.
        const answers = await tx.answer.findMany({
          where: {
            participantId: participant.id,
          },
          select: {
            id: true,
            jawaban: true,
            nilaiEssay: true,
            question: {
              select: {
                tipe: true,
                poin: true,
                options: {
                  select: {
                    id: true,
                    isCorrect: true,
                  },
                },
              },
            },
          },
        })

        let totalSkor = 0

        const correctIds: string[] = []
        const incorrectIds: string[] = []
        const essayIds: string[] = []

        for (const answer of answers) {
          let isCorrect = false
          const question = answer.question

          // PILIHAN GANDA
          if (question.tipe === 'PG') {
            const correctOption = question.options.find(
              (option) => option.isCorrect
            )

            if (
              correctOption &&
              answer.jawaban === correctOption.id
            ) {
              isCorrect = true
              totalSkor += question.poin
            }
          }

          // PILIHAN GANDA KOMPLEKS
          else if (question.tipe === 'PG_MULTI') {
            const correctOptions = question.options
              .filter((option) => option.isCorrect)
              .map((option) => option.id)
              .sort()

            const studentOptions = answer.jawaban
              .split(',')
              .filter(Boolean)
              .sort()

            if (
              correctOptions.length > 0 &&
              correctOptions.length === studentOptions.length &&
              correctOptions.every(
                (value, index) => value === studentOptions[index]
              )
            ) {
              isCorrect = true
              totalSkor += question.poin
            }
          }

          // BENAR / SALAH
          else if (question.tipe === 'BENAR_SALAH') {
            const studentAnswers = new Map<string, boolean>()

            for (const entry of answer.jawaban.split(',')) {
              const separatorIndex = entry.lastIndexOf(':')

              if (separatorIndex === -1) continue

              const optionId = entry.slice(0, separatorIndex)
              const value = entry.slice(separatorIndex + 1)

              if (value === 'true' || value === 'false') {
                studentAnswers.set(
                  optionId,
                  value === 'true'
                )
              }
            }

            const options = question.options

            isCorrect =
              options.length > 0 &&
              studentAnswers.size === options.length &&
              options.every((option) => {
                const studentValue = studentAnswers.get(option.id)

                return (
                  studentValue !== undefined &&
                  studentValue === option.isCorrect
                )
              })

            if (isCorrect) {
              totalSkor += question.poin
            }
          }

          // ESSAY
          else if (question.tipe === 'ESSAY') {
            // Essay menunggu penilaian guru.
            // Nilai yang sudah diberikan guru tetap dihitung.
            totalSkor += answer.nilaiEssay ?? 0
            essayIds.push(answer.id)
            continue
          }

          if (isCorrect) {
            correctIds.push(answer.id)
          } else {
            incorrectIds.push(answer.id)
          }
        }

        // Simpan hasil PG dan benar/salah secara berkelompok.
        if (correctIds.length > 0) {
          await tx.answer.updateMany({
            where: {
              id: { in: correctIds },
              participantId: participant.id,
            },
            data: {
              isCorrect: true,
            },
          })
        }

        if (incorrectIds.length > 0) {
          await tx.answer.updateMany({
            where: {
              id: { in: incorrectIds },
              participantId: participant.id,
            },
            data: {
              isCorrect: false,
            },
          })
        }

        // Essay belum dinilai benar atau salah.
        if (essayIds.length > 0) {
          await tx.answer.updateMany({
            where: {
              id: { in: essayIds },
              participantId: participant.id,
            },
            data: {
              isCorrect: null,
            },
          })
        }

        // Tandai selesai setelah seluruh penilaian berhasil.
        const updated = await tx.examParticipant.updateMany({
          where: {
            id: participant.id,
            userId: session.userId,
            status: 'SEDANG_UJIAN',
          },
          data: {
            status: 'SELESAI',
            waktuSelesai: new Date(),
            skor: totalSkor,
          },
        })

        if (updated.count !== 1) {
          throw new Error(
            'Status ujian berubah sebelum proses selesai.'
          )
        }

        return {
          type: 'SUCCESS' as const,
          skor: totalSkor,
        }
      },
      {
        maxWait: 10000,
        timeout: 30000,
      }
    )

    if (result.type === 'NOT_FOUND') {
      return NextResponse.json(
        { error: 'Data kepesertaan ujian tidak ditemukan.' },
        { status: 404 }
      )
    }

    if (result.type === 'NOT_ACTIVE') {
      return NextResponse.json(
        { error: 'Ujian tidak sedang berlangsung.' },
        { status: 403 }
      )
    }

    if (result.type === 'ALREADY_DONE') {
      return NextResponse.json({
        success: true,
        alreadyCompleted: true,
        skor: result.skor,
      })
    }

    return NextResponse.json(
      {
        success: true,
        skor: result.skor,
      },
      {
        headers: {
          'Cache-Control': 'no-store',
        },
      }
    )
  } catch (error) {
    console.error('Selesai ujian error:', error)

    return NextResponse.json(
      {
        error: 'Gagal menyelesaikan ujian. Silakan hubungi proktor.',
      },
      { status: 500 }
    )
  }
}