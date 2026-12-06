import { PrismaClient } from '../generated/prisma/client'
import { PrismaPg } from '@prisma/adapter-pg'

const connectionString = process.env.DATABASE_URL

if (!connectionString) {
  throw new Error('DATABASE_URL belum diatur di environment')
}

// ✅ POIN 9: Optimasi untuk Neon di Vercel
// Kita set max ke 1 atau 2. Vercel akan membuat banyak function,
// jadi biarkan Neon Pooler yang mengantre koneksinya.
const adapter = new PrismaPg({
  connectionString,
  max: 2, // <-- Diubah dari 10 ke 2
  connectionTimeoutMillis: 10000,
  idleTimeoutMillis: 30000,
})

const globalForPrisma = globalThis as unknown as {
  prisma: PrismaClient | undefined
}

export const prisma =
  globalForPrisma.prisma ??
  new PrismaClient({
    adapter,
    log:
      process.env.NODE_ENV === 'development'
        ? ['error', 'warn']
        : ['error'],
  })

if (process.env.NODE_ENV !== 'production') {
  globalForPrisma.prisma = prisma
}