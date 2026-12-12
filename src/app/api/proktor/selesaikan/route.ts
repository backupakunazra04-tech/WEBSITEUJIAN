import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'

export async function PUT(request: Request) {
  try {
    const session = await getSession()
    if (!session || session.role !== 'PROKTOR') {
      return NextResponse.json({ error: 'Akses ditolak.' }, { status: 403 })
    }

    const body = await request.json()
    const { participantId } = body

    if (typeof participantId !== 'string' || !participantId.trim()) {
      return NextResponse.json({ error: 'ID peserta tidak valid.' }, { status: 400 })
    }

    const result = await prisma.$transaction(async (tx) => {
      const participant = await tx.examParticipant.findUnique({
        where: { id: participantId },
        select: { id: true, status: true, skor: true },
      })

      if (!participant) return { type: 'NOT_FOUND' as const }
      if (participant.status === 'SELESAI') return { type: 'ALREADY_DONE' as const, skor: participant.skor ?? 0 }
      if (participant.status === 'DIHENTIKAN') return { type: 'STOPPED' as const }

      // Ambil jawaban dan soal
      const answers = await tx.answer.findMany({
        where: { participantId: participant.id },
        select: {
          id: true,
          jawaban: true,
          nilaiEssay: true,
          question: {
            select: {
              tipe: true,
              poin: true,
              options: { select: { id: true, isCorrect: true } },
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
          const correctOption = question.options.find((o) => o.isCorrect)
          if (correctOption && answer.jawaban === correctOption.id) {
            isCorrect = true
            totalSkor += question.poin
          }
        } else if (question.tipe === 'PG_MULTI') {
          const correctOptions = question.options.filter((o) => o.isCorrect).map((o) => o.id).sort()
          const studentOptions = answer.jawaban.split(',').filter(Boolean).sort()
          if (correctOptions.length > 0 && correctOptions.length === studentOptions.length && correctOptions.every((v, i) => v === studentOptions[i])) {
            isCorrect = true
            totalSkor += question.poin
          }
        } else if (question.tipe === 'BENAR_SALAH') {
          const studentAnswers = new Map<string, boolean>()
          for (const entry of answer.jawaban.split(',')) {
            const sep = entry.lastIndexOf(':')
            if (sep === -1) continue
            const optId = entry.slice(0, sep)
            const val = entry.slice(sep + 1)
            if (val === 'true' || val === 'false') studentAnswers.set(optId, val === 'true')
          }
          const options = question.options
          isCorrect = options.length > 0 && studentAnswers.size === options.length && options.every((o) => studentAnswers.get(o.id) === o.isCorrect)
          if (isCorrect) totalSkor += question.poin
        } else if (question.tipe === 'ESSAY') {
          totalSkor += answer.nilaiEssay ?? 0
          essayIds.push(answer.id)
          continue
        }

        if (isCorrect) correctIds.push(answer.id)
        else incorrectIds.push(answer.id)
      }

      if (correctIds.length > 0) await tx.answer.updateMany({ where: { id: { in: correctIds } }, data: { isCorrect: true } })
      if (incorrectIds.length > 0) await tx.answer.updateMany({ where: { id: { in: incorrectIds } }, data: { isCorrect: false } })
      if (essayIds.length > 0) await tx.answer.updateMany({ where: { id: { in: essayIds } }, data: { isCorrect: null } })

      await tx.examParticipant.update({
        where: { id: participant.id },
        data: { status: 'SELESAI', waktuSelesai: new Date(), skor: totalSkor },
      })

      return { type: 'SUCCESS' as const, skor: totalSkor }
    }, { maxWait: 10000, timeout: 30000 })

    if (result.type === 'NOT_FOUND') return NextResponse.json({ error: 'Peserta tidak ditemukan.' }, { status: 404 })
    if (result.type === 'STOPPED') return NextResponse.json({ error: 'Peserta sudah dihentikan.' }, { status: 400 })
    if (result.type === 'ALREADY_DONE') return NextResponse.json({ success: true, alreadyCompleted: true, skor: result.skor })

    return NextResponse.json({ success: true, skor: result.skor })
  } catch (error) {
    console.error('Selesaikan oleh proktor error:', error)
    return NextResponse.json({ error: 'Gagal menyelesaikan ujian.' }, { status: 500 })
  }
}