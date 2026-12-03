
import { NextRequest, NextResponse } from 'next/server'
import { prisma } from '@/lib/prisma'
import { getSession } from '@/lib/auth'
import bcrypt from 'bcrypt'

const ROLES = ['PESERTA', 'GURU', 'PROKTOR', 'ADMIN'] as const
const GRADES = ['X', 'XI', 'XII'] as const

type UserRole = (typeof ROLES)[number]
type GradeLevel = (typeof GRADES)[number]

type UserInput = {
  rowNumber?: number
  nama?: string
  username?: string
  password?: string
  role?: string
  gradeLevel?: string | null
  tanggalLahir?: string | null
}

function parseTanggal(value: unknown): Date | null {
  if (!value) return null

  if (value instanceof Date && !Number.isNaN(value.getTime())) {
    return new Date(
      Date.UTC(
        value.getFullYear(),
        value.getMonth(),
        value.getDate()
      )
    )
  }

  const text = String(value).trim()
  if (!text) return null

  let year: number
  let month: number
  let day: number

  const isoMatch = text.match(/^(\d{4})-(\d{1,2})-(\d{1,2})$/)

  if (isoMatch) {
    year = Number(isoMatch[1])
    month = Number(isoMatch[2])
    day = Number(isoMatch[3])
  } else {
    const localMatch = text.match(/^(\d{1,2})[/-](\d{1,2})[/-](\d{4})$/)

    if (!localMatch) return null

    day = Number(localMatch[1])
    month = Number(localMatch[2])
    year = Number(localMatch[3])
  }

  const date = new Date(Date.UTC(year, month - 1, day))

  if (
    date.getUTCFullYear() !== year ||
    date.getUTCMonth() !== month - 1 ||
    date.getUTCDate() !== day
  ) {
    return null
  }

  return date
}

function validateUser(input: UserInput) {
  const nama = String(input.nama ?? '').trim()
  const username = String(input.username ?? '').trim()
  const password = String(input.password ?? '')
  const role = String(input.role ?? 'PESERTA').trim().toUpperCase()
  const gradeValue = String(input.gradeLevel ?? '').trim().toUpperCase()

  if (!nama) {
    return { error: 'Nama wajib diisi.' }
  }

  if (!username) {
    return { error: 'Username wajib diisi.' }
  }

  if (/\s/.test(username)) {
    return { error: 'Username tidak boleh mengandung spasi.' }
  }

  if (!ROLES.includes(role as UserRole)) {
    return { error: 'Role tidak valid.' }
  }

  if (password.length < 6) {
    return { error: 'Password minimal 6 karakter.' }
  }

  let gradeLevel: GradeLevel | null = null
  let tanggalLahir: Date | null = null

  if (role === 'PESERTA') {
    if (!GRADES.includes(gradeValue as GradeLevel)) {
      return { error: 'Kelas harus X, XI, atau XII.' }
    }

    gradeLevel = gradeValue as GradeLevel

    tanggalLahir = parseTanggal(input.tanggalLahir)

    if (!tanggalLahir) {
      return { error: 'Tanggal lahir tidak valid atau belum diisi.' }
    }
  }

  return {
    data: {
      nama,
      username,
      password,
      role: role as UserRole,
      gradeLevel,
      tanggalLahir
    }
  }
}

async function checkAdmin() {
  const session = await getSession()

  if (!session) {
    return {
      ok: false,
      response: NextResponse.json(
        { error: 'Silakan login terlebih dahulu.' },
        { status: 401 }
      )
    }
  }

  if (session.role !== 'ADMIN') {
    return {
      ok: false,
      response: NextResponse.json(
        { error: 'Akses hanya untuk Admin.' },
        { status: 403 }
      )
    }
  }

  return { ok: true, session }
}

// GET: Ambil seluruh pengguna
export async function GET() {
  try {
    const auth = await checkAdmin()
    if (!auth.ok) return auth.response

    const users = await prisma.user.findMany({
      select: {
        id: true,
        username: true,
        nama: true,
        role: true,
        gradeLevel: true,
        tanggalLahir: true,
        createdAt: true
      },
      orderBy: [
        { role: 'asc' },
        { gradeLevel: 'asc' },
        { nama: 'asc' }
      ]
    })

    return NextResponse.json({ users })
  } catch (error) {
    console.error('GET USERS ERROR:', error)

    return NextResponse.json(
      { error: 'Gagal mengambil data pengguna.' },
      { status: 500 }
    )
  }
}

// POST: Tambah satu pengguna atau import banyak pengguna
export async function POST(request: NextRequest) {
  try {
    const auth = await checkAdmin()
    if (!auth.ok) return auth.response

    const body = await request.json()

    // Mode import Excel
    if (Array.isArray(body.users)) {
      const inputs = body.users as UserInput[]

      if (inputs.length === 0) {
        return NextResponse.json(
          { error: 'Tidak ada data untuk diimport.' },
          { status: 400 }
        )
      }

      if (inputs.length > 1000) {
        return NextResponse.json(
          { error: 'Maksimal 1000 akun dalam satu kali import.' },
          { status: 400 }
        )
      }

      const results: {
        row: number
        nama: string
        username: string
        status: 'BERHASIL' | 'GAGAL'
        message: string
      }[] = []

      const seenUsernames = new Set<string>()

      for (let index = 0; index < inputs.length; index++) {
        const input = inputs[index]
        const row = Number(input.rowNumber) || index + 2

        const nama = String(input.nama ?? '').trim()
        const username = String(input.username ?? '').trim()
        const normalizedUsername = username.toLowerCase()

        const fail = (message: string) => {
          results.push({
            row,
            nama,
            username,
            status: 'GAGAL',
            message
          })
        }
        
        const validation = validateUser(input)

        if ('error' in validation && typeof validation.error === 'string') {
          fail(validation.error)
          continue
        }

        if (seenUsernames.has(normalizedUsername)) {
          fail('Username duplikat di dalam file Excel.')
          continue
        }


        seenUsernames.add(normalizedUsername)

        try {
          const existing = await prisma.user.findUnique({
            where: { username },
            select: { id: true }
          })

          if (existing) {
            fail('Username sudah digunakan.')
            continue
          }

          const passwordHash = await bcrypt.hash(
            validation.data.password,
            10
          )

          await prisma.user.create({
            data: {
              nama: validation.data.nama,
              username: validation.data.username,
              passwordHash,
              passwordPlain: validation.data.password,
              role: validation.data.role,
              gradeLevel: validation.data.gradeLevel,
              tanggalLahir: validation.data.tanggalLahir
            }
          })

          results.push({
            row,
            nama,
            username,
            status: 'BERHASIL',
            message: 'Akun berhasil disimpan ke database.'
          })
        } catch (error: any) {
          console.error(`IMPORT ROW ${row} ERROR:`, error)

          if (error?.code === 'P2002') {
            fail('Username sudah digunakan oleh akun lain.')
          } else {
            fail('Gagal menyimpan akun ke database.')
          }
        }
      }

      const successCount = results.filter(
        item => item.status === 'BERHASIL'
      ).length

      const failCount = results.length - successCount

      return NextResponse.json({
        success: true,
        message: `Import selesai. ${successCount} berhasil, ${failCount} gagal.`,
        total: results.length,
        successCount,
        failCount,
        results
      })
    }

    // Mode tambah satu pengguna
    const input = body as UserInput

    const validation = validateUser(input)

    if ('error' in validation) {
      return NextResponse.json(
        { error: validation.error },
        { status: 400 }
      )
    }

    const existing = await prisma.user.findUnique({
      where: { username: validation.data.username },
      select: { id: true }
    })

    if (existing) {
      return NextResponse.json(
        { error: 'Username sudah digunakan.' },
        { status: 409 }
      )
    }

    const passwordHash = await bcrypt.hash(
      validation.data.password,
      10
    )

    const user = await prisma.user.create({
      data: {
        nama: validation.data.nama,
        username: validation.data.username,
        passwordHash,
        passwordPlain: validation.data.password,
        role: validation.data.role,
        gradeLevel: validation.data.gradeLevel,
        tanggalLahir: validation.data.tanggalLahir
      },
      select: {
        id: true,
        nama: true,
        username: true,
        role: true,
        gradeLevel: true,
        tanggalLahir: true,
        createdAt: true
      }
    })

    return NextResponse.json({
      success: true,
      message: 'Pengguna berhasil ditambahkan.',
      user
    })
  } catch (error: any) {
    console.error('POST USER ERROR:', error)

    if (error?.code === 'P2002') {
      return NextResponse.json(
        { error: 'Username sudah digunakan.' },
        { status: 409 }
      )
    }

    return NextResponse.json(
      { error: 'Terjadi kesalahan saat menyimpan pengguna.' },
      { status: 500 }
    )
  }
}

// PUT: Edit pengguna
export async function PUT(request: NextRequest) {
  try {
    const auth = await checkAdmin()
    if (!auth.ok) return auth.response

    const body = await request.json()
    const id = String(body.id ?? '').trim()

    if (!id) {
      return NextResponse.json(
        { error: 'ID pengguna tidak ditemukan.' },
        { status: 400 }
      )
    }

    const existingUser = await prisma.user.findUnique({
      where: { id }
    })

    if (!existingUser) {
      return NextResponse.json(
        { error: 'Pengguna tidak ditemukan.' },
        { status: 404 }
      )
    }

    const username = String(body.username ?? '').trim()
    const nama = String(body.nama ?? '').trim()
    const role = String(body.role ?? '').trim().toUpperCase()
    const gradeValue = String(body.gradeLevel ?? '').trim().toUpperCase()
    const password = String(body.password ?? '')

    if (!nama || !username) {
      return NextResponse.json(
        { error: 'Nama dan username wajib diisi.' },
        { status: 400 }
      )
    }

    if (/\s/.test(username)) {
      return NextResponse.json(
        { error: 'Username tidak boleh mengandung spasi.' },
        { status: 400 }
      )
    }

    if (!ROLES.includes(role as UserRole)) {
      return NextResponse.json(
        { error: 'Role tidak valid.' },
        { status: 400 }
      )
    }

    if (password && password.length < 6) {
      return NextResponse.json(
        { error: 'Password minimal 6 karakter.' },
        { status: 400 }
      )
    }

    let gradeLevel: GradeLevel | null = null
    let tanggalLahir: Date | null = null

    if (role === 'PESERTA') {
      if (!GRADES.includes(gradeValue as GradeLevel)) {
        return NextResponse.json(
          { error: 'Kelas harus X, XI, atau XII.' },
          { status: 400 }
        )
      }

      gradeLevel = gradeValue as GradeLevel
      tanggalLahir = parseTanggal(body.tanggalLahir)

      if (!tanggalLahir) {
        return NextResponse.json(
          { error: 'Tanggal lahir tidak valid atau belum diisi.' },
          { status: 400 }
        )
      }
    }

    const duplicate = await prisma.user.findFirst({
      where: {
        username,
        NOT: { id }
      },
      select: { id: true }
    })

    if (duplicate) {
      return NextResponse.json(
        { error: 'Username sudah digunakan oleh pengguna lain.' },
        { status: 409 }
      )
    }

    const updateData: any = {
      nama,
      username,
      role: role as UserRole,
      gradeLevel,
      tanggalLahir
    }

    if (password) {
      updateData.passwordHash = await bcrypt.hash(password, 10)
      updateData.passwordPlain = password
    }

    const user = await prisma.user.update({
      where: { id },
      data: updateData,
      select: {
        id: true,
        nama: true,
        username: true,
        role: true,
        gradeLevel: true,
        tanggalLahir: true,
        createdAt: true
      }
    })

    return NextResponse.json({
      success: true,
      message: 'Pengguna berhasil diperbarui.',
      user
    })
  } catch (error: any) {
    console.error('PUT USER ERROR:', error)

    if (error?.code === 'P2002') {
      return NextResponse.json(
        { error: 'Username sudah digunakan.' },
        { status: 409 }
      )
    }

    return NextResponse.json(
      { error: 'Gagal memperbarui pengguna.' },
      { status: 500 }
    )
  }
}

// DELETE: Hapus pengguna
export async function DELETE(request: NextRequest) {
  try {
    const auth = await checkAdmin()
    if (!auth.ok) return auth.response

    const { searchParams } = new URL(request.url)
    const id = searchParams.get('id')

    if (!id) {
      return NextResponse.json(
        { error: 'ID pengguna tidak ditemukan.' },
        { status: 400 }
      )
    }

    const session = auth.session

    const currentUserId =
      'userId' in session && typeof session.userId === 'string'
        ? session.userId
        : 'id' in session && typeof session.id === 'string'
          ? session.id
          : null

    if (currentUserId === id) {
      return NextResponse.json(
        { error: 'Akun yang sedang digunakan tidak dapat dihapus.' },
        { status: 400 }
      )
    }


const user = await prisma.user.findUnique({
  where: { id },
  include: {
    participants: {
      select: { id: true }
    }
  }
})

if (!user) {
  return NextResponse.json(
    { error: 'Pengguna tidak ditemukan.' },
    { status: 404 }
  )
}

if (user.role === 'ADMIN') {
  return NextResponse.json(
    { error: 'Akun Admin tidak dapat dihapus melalui halaman ini.' },
    { status: 403 }
  )
}

if (user.participants.length > 0) {
  return NextResponse.json(
    {
      error: 'Pengguna memiliki riwayat ujian. Akun tidak dapat dihapus.'
    },
    { status: 400 }
  )
}


    await prisma.user.delete({
      where: { id }
    })

    return NextResponse.json({
      success: true,
      message: 'Pengguna berhasil dihapus.'
    })
  } catch (error: any) {
    console.error('DELETE USER ERROR:', error)

    return NextResponse.json(
      { error: 'Gagal menghapus pengguna.' },
      { status: 500 }
    )
  }
}
