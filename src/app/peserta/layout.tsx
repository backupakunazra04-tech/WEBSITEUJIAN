
'use client'

import { useState } from 'react'
import Link from 'next/link'
import {
  LayoutDashboard,
  LogOut,
  ChevronLeft,
  ChevronRight,
} from 'lucide-react'

export default function PesertaLayout({
  children,
}: {
  children: React.ReactNode
}) {
  const [isSidebarOpen, setIsSidebarOpen] = useState(true)

  return (
    <div className="min-h-screen bg-[#F8FAFC] flex font-sans text-slate-800">

      {/* OVERLAY MOBILE */}
      {isSidebarOpen && (
        <div
          className="fixed inset-0 bg-black/30 z-20 lg:hidden"
          onClick={() => setIsSidebarOpen(false)}
        />
      )}

      {/* SIDEBAR PESERTA */}
      <aside
        className={`
          fixed top-0 left-0 h-full w-[260px]
          bg-white border-r border-slate-200
          flex flex-col z-30
          transition-transform duration-300 ease-in-out
          ${isSidebarOpen ? 'translate-x-0' : '-translate-x-full'}
        `}
      >
        {/* HEADER SIDEBAR */}
        <div className="h-16 flex items-center justify-between px-5 border-b border-slate-100 shrink-0">
          <div className="flex items-center min-w-0">
            <div className="w-8 h-8 rounded-lg bg-emerald-600 flex items-center justify-center text-white font-bold text-lg shadow-sm mr-3 shrink-0">
              U
            </div>

            <span className="text-lg font-bold text-slate-900 tracking-tight whitespace-nowrap">
              Ujian Siswa
            </span>
          </div>

          <button
            type="button"
            onClick={() => setIsSidebarOpen(false)}
            className="p-2 rounded-lg text-slate-500 hover:bg-slate-100 hover:text-emerald-600 transition-colors"
            aria-label="Tutup sidebar"
            title="Tutup sidebar"
          >
            <ChevronLeft size={20} />
          </button>
        </div>

        {/* MENU */}
        <nav className="flex-1 px-3 py-6 space-y-1">
          <Link
            href="/peserta/dashboard"
            className="flex items-center gap-3 px-3 py-2.5 bg-emerald-50 text-emerald-700 font-medium rounded-lg transition-colors border border-emerald-100"
          >
            <LayoutDashboard size={18} className="text-emerald-600 shrink-0" />
            Jadwal Ujian
          </Link>
        </nav>

        {/* LOGOUT */}
        <div className="p-4 border-t border-slate-100">
          <Link
            href="/api/auth/logout"
            className="flex items-center gap-3 px-3 py-2.5 text-red-500 hover:bg-red-50 rounded-lg transition-colors font-medium"
          >
            <LogOut size={18} className="text-red-400 shrink-0" />
            Keluar
          </Link>
        </div>
      </aside>

      {/* MAIN CONTENT */}
      <main
        className={`
          flex-1 flex flex-col min-h-screen min-w-0
          transition-[margin] duration-300 ease-in-out
          ${isSidebarOpen ? 'lg:ml-[260px]' : 'lg:ml-0'}
        `}
      >
        {/* HEADER */}
        <header className="bg-white h-16 border-b border-slate-200 flex items-center px-4 md:px-6 justify-between sticky top-0 z-10 shrink-0">

          <div className="flex items-center gap-3 min-w-0">

            {/* TOMBOL BUKA SIDEBAR */}
            {!isSidebarOpen && (
              <button
                type="button"
                onClick={() => setIsSidebarOpen(true)}
                className="p-2 rounded-lg border border-slate-200 bg-white text-slate-600 hover:bg-emerald-50 hover:text-emerald-600 transition-colors shrink-0"
                aria-label="Buka sidebar"
                title="Buka sidebar"
              >
                <ChevronRight size={20} />
              </button>
            )}

            <div className="text-sm text-slate-500 truncate">
              Siswa /
              <span className="ml-2 font-semibold text-slate-800">
                Panel Ujian
              </span>
            </div>
          </div>

          {/* PROFIL */}
          <div className="flex items-center gap-4 shrink-0">
            <div className="w-9 h-9 rounded-full bg-emerald-100 border border-emerald-200 flex items-center justify-center font-bold text-emerald-700 text-sm">
              S
            </div>
          </div>
        </header>

        {/* ISI HALAMAN */}
        <div className="p-4 md:p-6 lg:p-8 flex-1 min-w-0">
          {children}
        </div>
      </main>

    </div>
  )
}
