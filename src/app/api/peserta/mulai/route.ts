import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'
import { seededShuffle } from '@/lib/shuffle'

export async function POST(request: Request) {
  try {
    const session = await getSession()
    if (!session || session.role !== 'PESERTA') {
      return NextResponse.json({ error: 'Akses ditolak. Sesi login tidak valid.' }, { status: 403 })
    }

    const body = await request.json()
    const { scheduleId, token } = body

    // 1. Validasi Token
    const schedule = await prisma.examSchedule.findUnique({
      where: { id: scheduleId }
    })

    if (!schedule) return NextResponse.json({ error: 'Jadwal ujian tidak ditemukan.' }, { status: 404 })
    if (schedule.token.toUpperCase() !== token.toUpperCase()) {
      return NextResponse.json({ error: 'Token yang Anda masukkan salah.' }, { status: 400 })
    }

    const now = new Date()
    if (now < schedule.waktuMulai || now > schedule.waktuSelesai) {
      return NextResponse.json({ error: 'Waktu ujian belum dimulai atau sudah berakhir.' }, { status: 400 })
    }

    // 2. Cek Peserta (Gunakan try-catch khusus untuk menghindari crash saat bersamaan)
    let participant
    try {
      participant = await prisma.examParticipant.findUnique({
        where: { userId_scheduleId: { userId: session.userId, scheduleId } },
        include: { answers: true }
      })

      if (participant?.status === 'SELESAI') {
        return NextResponse.json({ error: 'Anda sudah menyelesaikan ujian ini.' }, { status: 400 })
      }
      if (participant?.status === 'DIHENTIKAN') {
        return NextResponse.json({ error: 'Ujian Anda dihentikan karena pelanggaran. Hubungi Proktor.' }, { status: 403 })
      }

      if (!participant) {
        // Jika belum ada, buat baru
        participant = await prisma.examParticipant.create({
          data: {
            userId: session.userId,
            scheduleId,
            status: 'SEDANG_UJIAN',
            waktuMulai: now,
            seedAcak: session.userId
          },
          include: { answers: true }
        })
      } else if (participant.status === 'BELUM_MULAI') {
        // Jika sudah ada tapi belum mulai
        participant = await prisma.examParticipant.update({
          where: { id: participant.id },
          data: { status: 'SEDANG_UJIAN', waktuMulai: now },
          include: { answers: true }
        })
      }
    } catch (dbError: any) {
      // Jika terjadi error database karena berebutan (Unique constraint / Connection pool)
      console.warn("Database sibuk saat membuat participant:", dbError.message)
      return NextResponse.json({ 
        error: 'Server sedang sibuk memproses banyak siswa. Silakan klik "Mulai Ujian" sekali lagi.' 
      }, { status: 503 }) // 503 = Service Unavailable
    }

    // 3. Ambil Soal (Lakukan setelah participant dipastikan ada)
    const questions = await prisma.question.findMany({
      where: { scheduleId },
      include: { options: true }
    })

    // 4. Acak Soal
    const shuffledQuestions = seededShuffle(questions, participant.seedAcak)
    
    const safeQuestions = shuffledQuestions.map((q: any) => ({
      id: q.id,
      tipe: q.tipe,
      stimulus: q.stimulus,
      teks: q.teks,
      gambarUrl: q.gambarUrl,
      poin: q.poin,
      options: seededShuffle(q.options, participant!.seedAcak + q.id).map((o: any) => ({
        id: o.id,
        teks: o.teks,
        gambarUrl: o.gambarUrl
      }))
    }))

    return NextResponse.json({ 
      success: true, 
      participantId: participant.id,
      questions: safeQuestions,
      waktuSelesai: schedule.waktuSelesai,
      jawabanLama: participant.answers
    })

  } catch (error) {
    console.error('Fatal Mulai ujian error:', error)
    return NextResponse.json({ error: 'Terjadi kesalahan sistem. Silakan refresh halaman.' }, { status: 500 })
  }
}