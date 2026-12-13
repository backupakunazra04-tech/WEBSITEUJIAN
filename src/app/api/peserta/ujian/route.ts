import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'

// ============================================================
// AUTOSAVE MASSAL JAWABAN PESERTA (BATCH)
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
    const { participantId, answers } = body

    if (
      typeof participantId !== 'string' ||
      !participantId.trim() ||
      !answers ||
      typeof answers !== 'object' ||
      Array.isArray(answers)
    ) {
      return NextResponse.json(
        { error: 'Data jawaban tidak valid.' },
        { status: 400 }
      )
    }

    const result = await prisma.$transaction(
      async (tx) => {
        // Kunci baris peserta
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

        // Periksa status dan deadline
        const participant = await tx.examParticipant.findUnique({
          where: { id: participantId },
          select: {
            id: true,
            scheduleId: true,
            status: true,
            deadline: true,
          },
        })

        if (!participant || participant.status !== 'SEDANG_UJIAN') {
          return {
            success: false as const,
            error: 'Ujian sudah selesai atau tidak sedang berlangsung.',
            status: 403,
          }
        }

        if (participant.deadline && new Date() > participant.deadline) {
          return {
            success: false as const,
            error: 'Waktu ujian telah habis. Jawaban tidak bisa disimpan.',
            status: 403,
          }
        }

        // Ambil daftar ID soal untuk validasi massal
        const questionIds = Object.keys(answers).filter(
          (qId) => typeof answers[qId] === 'string'
        )

        if (questionIds.length === 0) {
          return { success: true as const } // Tidak ada yang perlu disimpan
        }

        // Validasi apakah semua soal memang milik jadwal ini
        const validQuestions = await tx.question.findMany({
          where: {
            id: { in: questionIds },
            scheduleId: participant.scheduleId,
          },
          select: { id: true },
        })

        const validQuestionIds = new Set(
          validQuestions.map((q) => q.id)
        )

        // Siapkan data untuk upsert massal
        const upsertPromises = questionIds
          .filter((qId) => validQuestionIds.has(qId))
          .map((questionId) => {
            const jawaban = answers[questionId]

            return tx.answer.upsert({
              where: {
                participantId_questionId: {
                  participantId,
                  questionId,
                },
              },
              update: { jawaban },
              create: {
                participantId,
                questionId,
                jawaban,
              },
            })
          })

        // Jalankan semua upsert secara paralel di dalam transaksi
        await Promise.all(upsertPromises)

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
    console.error('Autosave massal error:', error)

    return NextResponse.json(
      {
        error: 'Gagal menyimpan jawaban. Silakan coba kembali.',
      },
      { status: 500 }
    )
  }
}

// ============================================================
// SELESAI UJIAN DAN PENILAIAN OTOMATIS (TIDAK BERUBAH)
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
    const { participantId, answers: submittedAnswers } = body

    if (
      typeof participantId !== 'string' ||
      !participantId.trim()
    ) {
      return NextResponse.json(
        { error: 'ID peserta tidak valid.' },
        { status: 400 }
      )
    }

    if (
      submittedAnswers !== undefined &&
      (!submittedAnswers ||
        typeof submittedAnswers !== 'object' ||
        Array.isArray(submittedAnswers) ||
        Object.values(submittedAnswers).some((value) => typeof value !== 'string'))
    ) {
      return NextResponse.json(
        { error: 'Format jawaban tidak valid.' },
        { status: 400 }
      )
    }

    const result = await prisma.$transaction(
      async (tx) => {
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
            scheduleId: true,
            status: true,
            skor: true,
            deadline: true,
          },
        })

        if (!participant) {
          return { type: 'NOT_FOUND' as const }
        }

        if (participant.status === 'SELESAI') {
          return {
            type: 'ALREADY_DONE' as const,
            skor: participant.skor ?? 0,
          }
        }

        if (participant.status !== 'SEDANG_UJIAN') {
          return { type: 'NOT_ACTIVE' as const }
        }

        // Beri toleransi 2 menit untuk request auto-submit yang terlambat
        // karena jaringan. Deadline tetap ditentukan oleh server.
        const SUBMIT_GRACE_MS = 2 * 60 * 1000
        if (
          participant.deadline &&
          Date.now() > participant.deadline.getTime() + SUBMIT_GRACE_MS
        ) {
          return { type: 'EXPIRED' as const }
        }

        // Frontend versi baru mengirim seluruh jawaban LocalStorage saat submit.
        // Frontend versi lama tidak mengirim field answers; jawaban lama tetap dipakai.
        if (submittedAnswers !== undefined) {
          const entries = Object.entries(submittedAnswers) as [string, string][]
          const questionIds = entries.map(([questionId]) => questionId)

          if (questionIds.length > 1000) {
            return { type: 'INVALID_ANSWERS' as const }
          }

          const questionsForValidation = questionIds.length
            ? await tx.question.findMany({
                where: {
                  id: { in: questionIds },
                  scheduleId: participant.scheduleId,
                },
                select: {
                  id: true,
                  tipe: true,
                  options: { select: { id: true } },
                },
              })
            : []

          if (questionsForValidation.length !== questionIds.length) {
            return { type: 'INVALID_ANSWERS' as const }
          }

          const questionMap = new Map(
            questionsForValidation.map((question) => [question.id, question])
          )

          for (const [questionId, value] of entries) {
            const question = questionMap.get(questionId)
            if (!question || value.length > 20000) {
              return { type: 'INVALID_ANSWERS' as const }
            }

            const optionIds = new Set(question.options.map((option) => option.id))

            if (question.tipe === 'PG' && value !== '' && !optionIds.has(value)) {
              return { type: 'INVALID_ANSWERS' as const }
            }

            if (question.tipe === 'PG_MULTI') {
              const selected = value.split(',').filter(Boolean)
              if (
                new Set(selected).size !== selected.length ||
                selected.some((id) => !optionIds.has(id))
              ) {
                return { type: 'INVALID_ANSWERS' as const }
              }
            }

            if (question.tipe === 'BENAR_SALAH') {
              const selected = value ? value.split(',') : []
              const selectedIds: string[] = []
              for (const entry of selected) {
                const separatorIndex = entry.lastIndexOf(':')
                const optionId = entry.slice(0, separatorIndex)
                const answerValue = entry.slice(separatorIndex + 1)
                if (
                  separatorIndex <= 0 ||
                  !['true', 'false'].includes(answerValue) ||
                  !optionIds.has(optionId)
                ) {
                  return { type: 'INVALID_ANSWERS' as const }
                }
                selectedIds.push(optionId)
              }
              if (new Set(selectedIds).size !== selectedIds.length) {
                return { type: 'INVALID_ANSWERS' as const }
              }
            }

            await tx.answer.upsert({
              where: {
                participantId_questionId: { participantId, questionId },
              },
              update: { jawaban: value },
              create: { participantId, questionId, jawaban: value },
            })
          }
        }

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

          else if (question.tipe === 'ESSAY') {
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

    if (result.type === 'EXPIRED') {
      return NextResponse.json(
        { error: 'Batas waktu pengiriman jawaban telah berakhir. Hubungi proktor.' },
        { status: 403 }
      )
    }

    if (result.type === 'INVALID_ANSWERS') {
      return NextResponse.json(
        { error: 'Ada jawaban yang tidak valid. Silakan muat ulang dan hubungi proktor.' },
        { status: 400 }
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