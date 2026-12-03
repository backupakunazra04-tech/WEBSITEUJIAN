
import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'

const VALID_TYPES = ['PG', 'PG_MULTI', 'ESSAY', 'BENAR_SALAH'] as const

type ValidQuestionType = (typeof VALID_TYPES)[number]

function normalizeQuestion(raw: any) {
  if (!raw || typeof raw !== 'object') {
    return null
  }

  if (!VALID_TYPES.includes(raw.tipe as ValidQuestionType)) {
    return null
  }

  const teks = String(raw.teks ?? '').trim()

  if (!teks) {
    return null
  }

  const poinNumber = Number(raw.poin)
  const poin =
    Number.isInteger(poinNumber) && poinNumber > 0
      ? poinNumber
      : 1

  const options = Array.isArray(raw.options)
    ? raw.options.map((opt: any) => ({
        teks: String(opt?.teks ?? ''),
        gambarUrl: opt?.gambarUrl
          ? String(opt.gambarUrl)
          : null,
        isCorrect: opt?.isCorrect === true
      }))
    : []

  return {
    tipe: raw.tipe as ValidQuestionType,
    stimulus: raw.stimulus
      ? String(raw.stimulus)
      : null,
    teks,
    gambarUrl: raw.gambarUrl
      ? String(raw.gambarUrl)
      : null,
    kunciEssay: raw.kunciEssay
      ? String(raw.kunciEssay)
      : null,
    poin,
    options
  }
}

// Membuat soal beserta pilihan jawabannya
async function createQuestions(
  tx: any,
  scheduleId: string,
  questions: NonNullable<ReturnType<typeof normalizeQuestion>[][number]>[],
  startOrder: number
) {
  for (let index = 0; index < questions.length; index++) {
    const question = questions[index]

    await tx.question.create({
      data: {
        scheduleId,
        tipe: question.tipe,
        stimulus: question.stimulus,
        teks: question.teks,
        gambarUrl: question.gambarUrl,
        kunciEssay: question.kunciEssay,
        poin: question.poin,
        urutan: startOrder + index + 1,
        options: {
          create: question.options
        }
      }
    })
  }
}

// 1. Ambil soal berdasarkan jadwal
export async function GET(request: Request) {
  try {
    const session = await getSession()

    if (!session || session.role !== 'GURU') {
      return NextResponse.json(
        { error: 'Akses ditolak' },
        { status: 403 }
      )
    }

    const { searchParams } = new URL(request.url)
    const scheduleId = searchParams.get('scheduleId')

    if (!scheduleId) {
      return NextResponse.json(
        { error: 'Schedule ID diperlukan' },
        { status: 400 }
      )
    }

    const questions = await prisma.question.findMany({
      where: { scheduleId },
      include: {
        options: true
      },
      orderBy: {
        urutan: 'asc'
      }
    })

    return NextResponse.json(
      { questions },
      {
        headers: {
          'Cache-Control': 'no-store'
        }
      }
    )
  } catch (error) {
    console.error('GET Questions Error:', error)

    return NextResponse.json(
      { error: 'Gagal mengambil data soal' },
      { status: 500 }
    )
  }
}

// 2. Tambah satu soal, import batch, atau timpa seluruh soal
export async function POST(request: Request) {
  try {
    const session = await getSession()

    if (!session || session.role !== 'GURU') {
      return NextResponse.json(
        { error: 'Akses ditolak' },
        { status: 403 }
      )
    }

    let body: any

    try {
      body = await request.json()
    } catch {
      return NextResponse.json(
        { error: 'Format data tidak valid' },
        { status: 400 }
      )
    }

    const { scheduleId } = body

    if (!scheduleId || typeof scheduleId !== 'string') {
      return NextResponse.json(
        { error: 'Schedule ID diperlukan' },
        { status: 400 }
      )
    }

    // Mode TIMPA SELURUH SOAL
    if (body.replace === true) {
      const rawQuestions = body.questions

      if (!Array.isArray(rawQuestions) || rawQuestions.length === 0) {
        return NextResponse.json(
          { error: 'Tidak ada soal untuk diimport' },
          { status: 400 }
        )
      }

      if (rawQuestions.length > 100) {
        return NextResponse.json(
          { error: 'Maksimal 100 soal dalam satu kali import' },
          { status: 400 }
        )
      }

      const normalizedQuestions = rawQuestions.map(normalizeQuestion)

      const invalidIndex = normalizedQuestions.findIndex(
        (question: ReturnType<typeof normalizeQuestion>) =>
          question === null
      )

      if (invalidIndex !== -1) {
        return NextResponse.json(
          {
            error: `Soal nomor ${invalidIndex + 1} tidak valid. Periksa tipe dan teks pertanyaannya.`
          },
          { status: 400 }
        )
      }

      const validQuestions = normalizedQuestions.filter(
        (
          question
        ): question is NonNullable<typeof question> => question !== null
      )

      const result = await prisma.$transaction(
        async (tx) => {
          // Kunci jadwal agar proses mulai ujian tidak berjalan
          // bersamaan dengan proses penggantian soal.
          const schedules = await tx.$queryRaw<
            Array<{
              id: string
              status: string
              tokenDirilis: boolean
            }>
          >`
            SELECT id, status, "tokenDirilis"
            FROM "ExamSchedule"
            WHERE id = ${scheduleId}
            FOR UPDATE
          `

          const schedule = schedules[0]

          if (!schedule) {
            throw new Error('JADWAL_TIDAK_DITEMUKAN')
          }

          if (
            schedule.status !== 'DRAFT' ||
            schedule.tokenDirilis === true
          ) {
            throw new Error('JADWAL_TIDAK_DRAFT')
          }

          // Tidak boleh menimpa jika sudah ada peserta.
          const participantCount = await tx.examParticipant.count({
            where: { scheduleId }
          })

          if (participantCount > 0) {
            throw new Error('SUDAH_ADA_PESERTA')
          }

          // Hapus seluruh soal lama.
          // QuestionOption ikut terhapus melalui onDelete: Cascade.
          // Tidak ada Answer yang boleh terhapus karena peserta
          // sudah dipastikan belum ada.
          await tx.question.deleteMany({
            where: { scheduleId }
          })

          // Masukkan seluruh soal baru.
          await createQuestions(
            tx,
            scheduleId,
            validQuestions,
            0
          )

          return {
            createdCount: validQuestions.length
          }
        },
        {
          maxWait: 10000,
          timeout: 30000
        }
      )

      return NextResponse.json({
        success: true,
        replaced: true,
        createdCount: result.createdCount,
        message: `Berhasil mengganti seluruh soal dengan ${result.createdCount} soal baru.`
      })
    }

    // Mode import batch lama (maksimal 20 soal)
    if (Array.isArray(body.questions)) {
      const rawQuestions = body.questions

      if (rawQuestions.length === 0) {
        return NextResponse.json(
          { error: 'Tidak ada soal untuk diimport' },
          { status: 400 }
        )
      }

      if (rawQuestions.length > 20) {
        return NextResponse.json(
          { error: 'Maksimal 20 soal dalam satu batch' },
          { status: 400 }
        )
      }

      const normalizedQuestions = rawQuestions.map(normalizeQuestion)

      const invalidIndex = normalizedQuestions.findIndex(
        (question: ReturnType<typeof normalizeQuestion>) =>
          question === null
      )

      if (invalidIndex !== -1) {
        return NextResponse.json(
          {
            error: `Data soal pada urutan ${invalidIndex + 1} tidak valid.`
          },
          { status: 400 }
        )
      }

      const validQuestions = normalizedQuestions.filter(
        (
          question: ReturnType<typeof normalizeQuestion>
        ): question is NonNullable<ReturnType<typeof normalizeQuestion>> =>
          question !== null
      )

      const createdQuestions = await prisma.$transaction(
        async (tx) => {
          const existingCount = await tx.question.count({
            where: { scheduleId }
          })

          await createQuestions(
            tx,
            scheduleId,
            validQuestions,
            existingCount
          )

          return validQuestions.length
        },
        {
          maxWait: 10000,
          timeout: 30000
        }
      )

      return NextResponse.json({
        success: true,
        createdCount: createdQuestions
      })
    }

    // Mode tambah satu soal (manual)
    const question = normalizeQuestion(body)

    if (!question) {
      return NextResponse.json(
        { error: 'Data soal tidak lengkap atau tipe soal tidak valid' },
        { status: 400 }
      )
    }

    const newQuestion = await prisma.$transaction(async (tx) => {
      const countSoal = await tx.question.count({
        where: { scheduleId }
      })

      return tx.question.create({
        data: {
          scheduleId,
          tipe: question.tipe,
          stimulus: question.stimulus,
          teks: question.teks,
          gambarUrl: question.gambarUrl,
          kunciEssay: question.kunciEssay,
          poin: question.poin,
          urutan: countSoal + 1,
          options: {
            create: question.options
          }
        }
      })
    })

    return NextResponse.json({
      success: true,
      question: newQuestion
    })
  } catch (error) {
    console.error('POST Questions Error:', error)

    if (error instanceof Error) {
      if (error.message === 'JADWAL_TIDAK_DITEMUKAN') {
        return NextResponse.json(
          { error: 'Jadwal ujian tidak ditemukan' },
          { status: 404 }
        )
      }

      if (error.message === 'JADWAL_TIDAK_DRAFT') {
        return NextResponse.json(
          {
            error: 'Soal hanya dapat ditimpa ketika jadwal masih berstatus DRAFT dan token belum dirilis.'
          },
          { status: 409 }
        )
      }

      if (error.message === 'SUDAH_ADA_PESERTA') {
        return NextResponse.json(
          {
            error: 'Soal tidak dapat ditimpa karena sudah ada peserta pada jadwal ini.'
          },
          { status: 409 }
        )
      }
    }

    return NextResponse.json(
      { error: 'Gagal menyimpan soal ke database' },
      { status: 500 }
    )
  }
}

// 3. Hapus soal
export async function DELETE(request: Request) {
  try {
    const session = await getSession()

    if (!session || session.role !== 'GURU') {
      return NextResponse.json(
        { error: 'Akses ditolak' },
        { status: 403 }
      )
    }

    const { searchParams } = new URL(request.url)
    const questionId = searchParams.get('id')

    if (!questionId) {
      return NextResponse.json(
        { error: 'ID soal diperlukan' },
        { status: 400 }
      )
    }

    await prisma.question.delete({
      where: { id: questionId }
    })

    return NextResponse.json({ success: true })
  } catch (error) {
    console.error('DELETE Question Error:', error)

    return NextResponse.json(
      { error: 'Gagal menghapus soal' },
      { status: 500 }
    )
  }
}

// 4. Edit soal
export async function PUT(request: Request) {
  try {
    const session = await getSession()

    if (!session || session.role !== 'GURU') {
      return NextResponse.json(
        { error: 'Akses ditolak' },
        { status: 403 }
      )
    }

    const body = await request.json()
    const { id } = body

    if (!id) {
      return NextResponse.json(
        { error: 'ID soal diperlukan' },
        { status: 400 }
      )
    }

    const question = normalizeQuestion(body)

    if (!question) {
      return NextResponse.json(
        { error: 'Data soal tidak lengkap atau tipe soal tidak valid' },
        { status: 400 }
      )
    }

    const updatedQuestion = await prisma.$transaction(async (tx) => {
      await tx.questionOption.deleteMany({
        where: { questionId: id }
      })

      return tx.question.update({
        where: { id },
        data: {
          tipe: question.tipe,
          stimulus: question.stimulus,
          teks: question.teks,
          gambarUrl: question.gambarUrl,
          kunciEssay: question.kunciEssay,
          poin: question.poin,
          options: {
            create: question.options
          }
        },
        include: {
          options: true
        }
      })
    })

    return NextResponse.json({
      success: true,
      question: updatedQuestion
    })
  } catch (error) {
    console.error('PUT Questions Error:', error)

    return NextResponse.json(
      { error: 'Gagal mengedit soal' },
      { status: 500 }
    )
  }
}
