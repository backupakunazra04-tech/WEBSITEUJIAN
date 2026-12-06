import { SignJWT, jwtVerify } from 'jose'
import { cookies } from 'next/headers'

// 1. Ambil secret dari environment variable
const secretKey = process.env.JWT_SECRET

// 2. VALIDASI KETAT: Jika JWT_SECRET tidak ada, lempar error saat aplikasi start
if (!secretKey) {
  throw new Error(
    'FATAL ERROR: JWT_SECRET belum diatur di Environment Variables. Aplikasi tidak bisa dijalankan demi keamanan.'
  )
}

const key = new TextEncoder().encode(secretKey)

export async function encrypt(payload: any) {
  return await new SignJWT(payload)
    .setProtectedHeader({ alg: 'HS256' })
    .setIssuedAt()
    .setExpirationTime('1d')
    .sign(key)
}

export async function decrypt(input: string): Promise<any> {
  const { payload } = await jwtVerify(input, key, {
    algorithms: ['HS256'],
  })
  return payload
}

export async function getSession() {
  try {
    // Saat proses build (prerender), cookies() akan error.
    // Kita tangkap error-nya agar build tidak gagal.
    const cookieStore = await cookies()
    const session = cookieStore.get('session')?.value
    if (!session) return null
    return await decrypt(session)
  } catch (error) {
    // Jika error terjadi saat build, kembalikan null
    return null
  }
}