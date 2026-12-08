import { NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'

export async function GET(request: Request) {
  try {
    const session = await getSession()
    if (!session || session.role !== 'PROKTOR') {
      return NextResponse.json({ error: 'Akses ditolak.' }, { status: 403 })
    }

    const { searchParams } = new URL(request.url)
    const participantId = searchParams.get('participantId')

    if (!participantId) {
      return NextResponse.json({ error: 'ID peserta diperlukan.' }, { status: 400 })
    }

    const violations = await prisma.violation.findMany({
      where: { participantId },
      orderBy: { createdAt: 'desc' },
      select: {
        id: true,
        tipe: true,
        level: true,
        detail: true,
        createdAt: true,
      },
    })

    return NextResponse.json({ success: true, violations })
  } catch (error) {
    console.error('Gagal mengambil riwayat pelanggaran:', error)
    return NextResponse.json({ error: 'Gagal mengambil data.' }, { status: 500 })
  }
}