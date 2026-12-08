import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'

export async function PUT(request: Request) {
  try {
    const session = await getSession()

    if (
      !session ||
      session.role !== 'PROKTOR' ||
      typeof session.userId !== 'string'
    ) {
      return NextResponse.json(
        { error: 'Akses ditolak.' },
        { status: 403 }
      )
    }

    const body = await request.json()
    const { id } = body

    if (typeof id !== 'string' || !id.trim()) {
      return NextResponse.json(
        { error: 'ID peserta tidak valid.' },
        { status: 400 }
      )
    }

    const result = await prisma.$transaction(async (tx) => {
      const participant = await tx.examParticipant.findUnique({
        where: { id },
        select: {
          id: true,
          status: true,
          user: {
            select: {
              nama: true,
            },
          },
        },
      })

      if (!participant) {
        return { type: 'NOT_FOUND' as const }
      }

      // Hanya tolak jika siswa sudah SELESAI.
      if (participant.status === 'SELESAI') {
        return {
          type: 'ALREADY_FINISHED' as const,
          status: participant.status,
        }
      }

      // ✅ TIDAK ADA tx.violation.deleteMany() DI SINI
      // Pelanggaran tetap tersimpan untuk riwayat.

      // Paksa kembalikan status peserta menjadi SEDANG_UJIAN
      await tx.examParticipant.update({
        where: { id },
        data: {
          status: 'SEDANG_UJIAN',
          waktuSelesai: null,
        },
      })

      await tx.auditLog.create({
        data: {
          userId: session.userId,
          aksi: 'RESET_PESERTA',
          detail: `Proktor membuka kunci ujian untuk peserta ${participant.user.nama} (ID: ${id}) TANPA menghapus riwayat pelanggaran.`,
        },
      })

      return { type: 'SUCCESS' as const }
    })

    if (result.type === 'NOT_FOUND') {
      return NextResponse.json(
        { error: 'Peserta tidak ditemukan.' },
        { status: 404 }
      )
    }

    if (result.type === 'ALREADY_FINISHED') {
      return NextResponse.json(
        {
          error: `Peserta tidak dapat dibuka karena sudah menyelesaikan ujian.`,
        },
        { status: 409 }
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
    console.error('Reset peserta error:', error)

    return NextResponse.json(
      { error: 'Gagal membuka kunci peserta.' },
      { status: 500 }
    )
  }
}