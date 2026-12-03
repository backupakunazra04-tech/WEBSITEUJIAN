
import { NextResponse } from 'next/server'
import { randomInt } from 'node:crypto'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'

const TOKEN_CHARS = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'

function generateToken() {
  let token = ''

  for (let i = 0; i < 6; i++) {
    token += TOKEN_CHARS[randomInt(TOKEN_CHARS.length)]
  }

  return token
}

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

    let body: unknown

    try {
      body = await request.json()
    } catch {
      return NextResponse.json(
        { error: 'Format JSON tidak valid.' },
        { status: 400 }
      )
    }

    if (!body || typeof body !== 'object') {
      return NextResponse.json(
        { error: 'Data permintaan tidak valid.' },
        { status: 400 }
      )
    }

    const { scheduleId, action } = body as {
      scheduleId?: unknown
      action?: unknown
    }

    if (
      typeof scheduleId !== 'string' ||
      !scheduleId.trim()
    ) {
      return NextResponse.json(
        { error: 'ID jadwal tidak valid.' },
        { status: 400 }
      )
    }

    if (action !== 'AKTIFKAN' && action !== 'SELESAIKAN') {
      return NextResponse.json(
        { error: 'Aksi tidak valid.' },
        { status: 400 }
      )
    }

    const result = await prisma.$transaction(async (tx) => {
      const schedule = await tx.examSchedule.findUnique({
        where: { id: scheduleId },
        select: {
          id: true,
          status: true,
        },
      })

      if (!schedule) {
        return { type: 'NOT_FOUND' as const }
      }

      if (action === 'AKTIFKAN') {
        if (schedule.status !== 'DRAFT') {
          return {
            type: 'INVALID_STATUS' as const,
            status: schedule.status,
          }
        }

        const token = generateToken()

        const updated = await tx.examSchedule.updateMany({
          where: {
            id: scheduleId,
            status: 'DRAFT',
          },
          data: {
            status: 'AKTIF',
            token,
            tokenDirilis: true,
          },
        })

        if (updated.count !== 1) {
          return { type: 'CONFLICT' as const }
        }

        await tx.auditLog.create({
          data: {
            userId: session.userId,
            aksi: 'RILIS_TOKEN',
            detail: `Proktor merilis token untuk jadwal ID: ${scheduleId}`,
          },
        })

        const updatedSchedule = await tx.examSchedule.findUnique({
          where: { id: scheduleId },
        })

        return {
          type: 'SUCCESS' as const,
          schedule: updatedSchedule,
        }
      }

      if (schedule.status !== 'AKTIF') {
        return {
          type: 'INVALID_STATUS' as const,
          status: schedule.status,
        }
      }

      const updated = await tx.examSchedule.updateMany({
        where: {
          id: scheduleId,
          status: 'AKTIF',
        },
        data: {
          status: 'SELESAI',
          tokenDirilis: false,
        },
      })

      if (updated.count !== 1) {
        return { type: 'CONFLICT' as const }
      }

      await tx.auditLog.create({
        data: {
          userId: session.userId,
          aksi: 'HENTIKAN_UJIAN',
          detail: `Proktor menghentikan ujian untuk jadwal ID: ${scheduleId}`,
        },
      })

      const updatedSchedule = await tx.examSchedule.findUnique({
        where: { id: scheduleId },
      })

      return {
        type: 'SUCCESS' as const,
        schedule: updatedSchedule,
      }
    })

    if (result.type === 'NOT_FOUND') {
      return NextResponse.json(
        { error: 'Jadwal ujian tidak ditemukan.' },
        { status: 404 }
      )
    }

    if (result.type === 'INVALID_STATUS') {
      return NextResponse.json(
        {
          error: `Jadwal tidak dapat diproses karena statusnya ${result.status}.`,
        },
        { status: 409 }
      )
    }

    if (result.type === 'CONFLICT') {
      return NextResponse.json(
        { error: 'Status jadwal berubah. Silakan muat ulang halaman.' },
        { status: 409 }
      )
    }

    return NextResponse.json(
      {
        success: true,
        schedule: result.schedule,
      },
      {
        headers: {
          'Cache-Control': 'no-store',
        },
      }
    )
  } catch (error) {
    console.error('Proktor token error:', error)

    return NextResponse.json(
      { error: 'Gagal mengubah status jadwal ujian.' },
      { status: 500 }
    )
  }
}
