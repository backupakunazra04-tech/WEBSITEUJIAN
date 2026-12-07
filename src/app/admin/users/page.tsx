'use client'

import { useEffect, useMemo, useRef, useState } from 'react'
import * as XLSX from 'xlsx'
import {
  Users,
  PlusCircle,
  Pencil,
  Trash2,
  GraduationCap,
  ShieldCheck,
  UserCircle,
  X,
  Loader2,
  Upload,
  Download,
  Search,
  RefreshCw,
  CheckCircle2,
  AlertCircle
} from 'lucide-react'

type User = {
  id: string
  username: string
  nama: string
  role: string
  gradeLevel: string | null
  tanggalLahir: string | null
  createdAt: string
}

type ImportResult = {
  row: number
  nama: string
  username: string
  status: 'BERHASIL' | 'GAGAL'
  message: string
}

type TabType = 'SEMUA' | 'X' | 'XI' | 'XII' | 'X_3' | 'XI_3' | 'GURU' | 'PROKTOR' | 'ADMIN'

const EMPTY_FORM = {
  nama: '',
  username: '',
  password: '',
  role: 'PESERTA',
  gradeLevel: 'X',
  tanggalLahir: ''
}

const TABS: { id: TabType; label: string }[] = [
  { id: 'SEMUA', label: 'Semua' },
  { id: 'X', label: 'Kelas X' },
  { id: 'XI', label: 'Kelas XI' },
  { id: 'XII', label: 'Kelas XII' },
  { id: 'X_3', label: 'Kelas X-3' },   // ✅ Tambahan
  { id: 'XI_3', label: 'Kelas XI-3' }, // ✅ Tambahan
  { id: 'GURU', label: 'Guru' },
  { id: 'PROKTOR', label: 'Proktor' },
  { id: 'ADMIN', label: 'Admin' }
]

function formatDate(value: string | null) {
  if (!value) return '-'

  const date = new Date(value)

  if (Number.isNaN(date.getTime())) return '-'

  return date.toLocaleDateString('id-ID', {
    day: '2-digit',
    month: 'long',
    year: 'numeric',
    timeZone: 'UTC'
  })
}

function getExcelDate(value: unknown): string | null {
  if (value === null || value === undefined || value === '') {
    return null
  }

  if (value instanceof Date && !Number.isNaN(value.getTime())) {
    return [
      value.getFullYear(),
      String(value.getMonth() + 1).padStart(2, '0'),
      String(value.getDate()).padStart(2, '0')
    ].join('-')
  }

  if (typeof value === 'number') {
    const parsed = XLSX.SSF.parse_date_code(value)

    if (!parsed) return null

    return [
      String(parsed.y).padStart(4, '0'),
      String(parsed.m).padStart(2, '0'),
      String(parsed.d).padStart(2, '0')
    ].join('-')
  }

  const text = String(value).trim()

  if (!text) return null

  if (/^\d{4}-\d{2}-\d{2}$/.test(text)) {
    return text
  }

  const match = text.match(/^(\d{1,2})[/-](\d{1,2})[/-](\d{4})$/)

  if (match) {
    const day = Number(match[1])
    const month = Number(match[2])
    const year = Number(match[3])

    const date = new Date(Date.UTC(year, month - 1, day))

    if (
      date.getUTCFullYear() !== year ||
      date.getUTCMonth() !== month - 1 ||
      date.getUTCDate() !== day
    ) {
      return null
    }

    return [
      String(year).padStart(4, '0'),
      String(month).padStart(2, '0'),
      String(day).padStart(2, '0')
    ].join('-')
  }

  return null
}

export default function KelolaUserPage() {
  const [users, setUsers] = useState<User[]>([])
  const [loading, setLoading] = useState(true)

  const [activeTab, setActiveTab] = useState<TabType>('SEMUA')
  const [search, setSearch] = useState('')

  const [isModalOpen, setIsModalOpen] = useState(false)
  const [editingId, setEditingId] = useState<string | null>(null)
  const [formData, setFormData] = useState(EMPTY_FORM)
  const [formError, setFormError] = useState('')
  const [isSubmitting, setIsSubmitting] = useState(false)

  const [importing, setImporting] = useState(false)
  const [importResults, setImportResults] = useState<ImportResult[] | null>(null)

  const fileInputRef = useRef<HTMLInputElement>(null)

  useEffect(() => {
    fetchUsers()
  }, [])

  const fetchUsers = async () => {
    try {
      setLoading(true)

      const res = await fetch('/api/admin/users', {
        cache: 'no-store'
      })

      const data = await res.json()

      if (!res.ok) {
        throw new Error(data.error || 'Gagal mengambil data pengguna.')
      }

      setUsers(data.users || [])
    } catch (error) {
      console.error('Gagal mengambil pengguna:', error)

      alert(
        error instanceof Error
          ? error.message
          : 'Gagal mengambil data pengguna.'
      )
    } finally {
      setLoading(false)
    }
  }

    const counts = useMemo(() => ({
    SEMUA: users.length,
    X: users.filter(user =>
      user.role === 'PESERTA' && user.gradeLevel === 'X'
    ).length,
    XI: users.filter(user =>
      user.role === 'PESERTA' && user.gradeLevel === 'XI'
    ).length,
    XII: users.filter(user =>
      user.role === 'PESERTA' && user.gradeLevel === 'XII'
    ).length,
    X_3: users.filter(user => // ✅ Tambahan
      user.role === 'PESERTA' && user.gradeLevel === 'X_3'
    ).length,
    XI_3: users.filter(user => // ✅ Tambahan
      user.role === 'PESERTA' && user.gradeLevel === 'XI_3'
    ).length,
    GURU: users.filter(user => user.role === 'GURU').length,
    PROKTOR: users.filter(user => user.role === 'PROKTOR').length,
    ADMIN: users.filter(user => user.role === 'ADMIN').length
  }), [users])

    const filteredUsers = useMemo(() => {
    let result = [...users]

    // ✅ Perbaikan: Tambahkan X_3 dan XI_3 ke dalam pengecekan
    if (
      activeTab === 'X' || 
      activeTab === 'XI' || 
      activeTab === 'XII' ||
      activeTab === 'X_3' ||
      activeTab === 'XI_3'
    ) {
      result = result.filter(
        user => user.role === 'PESERTA' && user.gradeLevel === activeTab
      )
    } else if (activeTab !== 'SEMUA') {
      result = result.filter(user => user.role === activeTab)
    }

    const keyword = search.trim().toLowerCase()

    if (keyword) {
      result = result.filter(user =>
        user.nama.toLowerCase().includes(keyword) ||
        user.username.toLowerCase().includes(keyword)
      )
    }

    return result
  }, [users, activeTab, search])

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()

    setFormError('')
    setIsSubmitting(true)

    try {
      const method = editingId ? 'PUT' : 'POST'

      const payload: Record<string, unknown> = {
        ...formData,
        id: editingId
      }

      if (editingId && !formData.password) {
        delete payload.password
      }

      if (formData.role !== 'PESERTA') {
        payload.gradeLevel = null
        payload.tanggalLahir = null
      }

      const res = await fetch('/api/admin/users', {
        method,
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify(payload)
      })

      const data = await res.json()

      if (!res.ok) {
        setFormError(data.error || 'Gagal menyimpan pengguna.')
        return
      }

      setIsModalOpen(false)
      setEditingId(null)
      setFormData(EMPTY_FORM)

      await fetchUsers()
    } catch (error) {
      console.error('Simpan pengguna error:', error)
      setFormError('Terjadi kesalahan jaringan.')
    } finally {
      setIsSubmitting(false)
    }
  }

  const handleEditClick = (user: User) => {
    setEditingId(user.id)

    setFormData({
      nama: user.nama,
      username: user.username,
      password: '',
      role: user.role,
      gradeLevel: user.gradeLevel || 'X',
      tanggalLahir: user.tanggalLahir
        ? new Date(user.tanggalLahir).toISOString().slice(0, 10)
        : ''
    })

    setFormError('')
    setIsModalOpen(true)
  }

  const handleOpenTambah = () => {
    setEditingId(null)
    setFormData(EMPTY_FORM)
    setFormError('')
    setIsModalOpen(true)
  }

  const handleHapusUser = async (id: string, nama: string) => {
    const konfirmasi = window.confirm(
      `Yakin ingin menghapus akun "${nama}"?`
    )

    if (!konfirmasi) return

    try {
      const res = await fetch(
        `/api/admin/users?id=${encodeURIComponent(id)}`,
        { method: 'DELETE' }
      )

      const data = await res.json()

      if (!res.ok) {
        alert(data.error || 'Gagal menghapus pengguna.')
        return
      }

      await fetchUsers()
    } catch (error) {
      console.error('Hapus pengguna error:', error)
      alert('Terjadi kesalahan jaringan.')
    }
  }

  const downloadTemplateExcel = () => {
    const templateData = [
      {
        Nama: 'Budi Santoso',
        Username: 'budi123',
        Password: 'password123',
        Role: 'PESERTA',
        Kelas: 'X',
        TanggalLahir: '2008-05-20'
      },
      {
        Nama: 'Siti Guru',
        Username: 'siti_guru',
        Password: 'guru123',
        Role: 'GURU',
        Kelas: '',
        TanggalLahir: ''
      }
    ]

    const worksheet = XLSX.utils.json_to_sheet(templateData)

    worksheet['!cols'] = [
      { wch: 25 },
      { wch: 20 },
      { wch: 20 },
      { wch: 15 },
      { wch: 12 },
      { wch: 18 }
    ]

    const workbook = XLSX.utils.book_new()

    XLSX.utils.book_append_sheet(
      workbook,
      worksheet,
      'Template User'
    )

    XLSX.writeFile(workbook, 'Template_Import_User.xlsx')
  }

  const handleImportExcel = async (
    e: React.ChangeEvent<HTMLInputElement>
  ) => {
    const file = e.target.files?.[0]

    if (!file) return

    setImportResults(null)
    setImporting(true)

    try {
      const buffer = await file.arrayBuffer()

      const workbook = XLSX.read(buffer, {
        type: 'array',
        cellDates: true
      })

      const sheetName = workbook.SheetNames[0]

      if (!sheetName) {
        throw new Error('File Excel tidak memiliki sheet.')
      }

      const worksheet = workbook.Sheets[sheetName]

      const jsonData = XLSX.utils.sheet_to_json(
        worksheet,
        { defval: '', raw: true }
      ) as Record<string, unknown>[]

      if (jsonData.length === 0) {
        throw new Error('File Excel kosong.')
      }

      const usersToImport = jsonData.map((row, index) => ({
        rowNumber: index + 2,
        nama: String(row.Nama ?? '').trim(),
        username: String(row.Username ?? '').trim(),
        password: String(row.Password ?? '').trim() || '123456',
        role: String(row.Role ?? 'PESERTA').trim().toUpperCase() || 'PESERTA',
        gradeLevel: String(row.Kelas ?? '').trim().toUpperCase() || null,
        tanggalLahir: getExcelDate(row.TanggalLahir)
      }))

      const res = await fetch('/api/admin/users', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify({
          users: usersToImport
        })
      })

      const data = await res.json()

      if (!res.ok) {
        throw new Error(data.error || 'Import gagal diproses.')
      }

      setImportResults(data.results || [])

      await fetchUsers()

    } catch (error) {
      console.error('Import Excel error:', error)

      alert(
        error instanceof Error
          ? error.message
          : 'Gagal membaca file Excel.'
      )
    } finally {
      setImporting(false)

      if (fileInputRef.current) {
        fileInputRef.current.value = ''
      }
    }
  }

  const getRoleBadge = (role: string) => {
    if (role === 'ADMIN') {
      return (
        <span className="flex items-center gap-1.5 w-max bg-emerald-100 text-emerald-800 px-2.5 py-1 rounded-md text-xs font-bold border border-emerald-200">
          <ShieldCheck size={14} /> ADMIN
        </span>
      )
    }

    if (role === 'GURU') {
      return (
        <span className="flex items-center gap-1.5 w-max bg-teal-50 text-teal-700 px-2.5 py-1 rounded-md text-xs font-semibold border border-teal-200">
          <GraduationCap size={14} /> GURU
        </span>
      )
    }

    if (role === 'PROKTOR') {
      return (
        <span className="flex items-center gap-1.5 w-max bg-slate-100 text-slate-700 px-2.5 py-1 rounded-md text-xs font-semibold border border-slate-300">
          <UserCircle size={14} /> PROKTOR
        </span>
      )
    }

    return (
      <span className="flex items-center gap-1.5 w-max bg-blue-50 text-blue-700 px-2.5 py-1 rounded-md text-xs font-semibold border border-blue-200">
        <Users size={14} /> PESERTA
      </span>
    )
  }

  const successCount =
    importResults?.filter(item => item.status === 'BERHASIL').length || 0

  const failCount =
    importResults?.filter(item => item.status === 'GAGAL').length || 0

  return (
    <div className="max-w-7xl w-full mx-auto space-y-6">

      {/* HEADER */}
      <div className="flex flex-col lg:flex-row justify-between lg:items-end gap-4">
        <div>
          <h2 className="text-2xl font-bold text-slate-900">
            Data Pengguna
          </h2>

          <p className="text-sm text-slate-500 mt-1">
            Kelola akun peserta berdasarkan kelas serta akun Guru, Proktor, dan Admin.
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <button
            onClick={downloadTemplateExcel}
            disabled={importing}
            className="flex items-center gap-2 bg-white border border-slate-300 text-slate-700 hover:bg-slate-50 px-4 py-2.5 rounded-lg font-medium shadow-sm disabled:opacity-50"
          >
            <Download size={17} />
            Template Excel
          </button>

          <input
            ref={fileInputRef}
            type="file"
            accept=".xlsx,.xls,.csv"
            className="hidden"
            onChange={handleImportExcel}
            disabled={importing}
          />

          <button
            onClick={() => fileInputRef.current?.click()}
            disabled={importing}
            className="flex items-center gap-2 bg-blue-600 hover:bg-blue-700 text-white px-4 py-2.5 rounded-lg font-medium shadow-sm disabled:opacity-60"
          >
            {importing
              ? <Loader2 size={17} className="animate-spin" />
              : <Upload size={17} />
            }

            {importing ? 'Mengimport...' : 'Import Excel'}
          </button>

          <button
            onClick={handleOpenTambah}
            disabled={importing}
            className="flex items-center gap-2 bg-emerald-600 hover:bg-emerald-700 text-white px-4 py-2.5 rounded-lg font-medium shadow-sm disabled:opacity-50"
          >
            <PlusCircle size={17} />
            Tambah User
          </button>
        </div>
      </div>

      {/* RINGKASAN */}
      <div className="grid grid-cols-2 md:grid-cols-4 xl:grid-cols-8 gap-3">
        {TABS.map(tab => (
          <button
            key={tab.id}
            onClick={() => setActiveTab(tab.id)}
            className={`text-left rounded-xl border p-4 transition-all ${
              activeTab === tab.id
                ? 'border-emerald-500 bg-emerald-50 ring-1 ring-emerald-200'
                : 'border-slate-200 bg-white hover:border-emerald-300'
            }`}
          >
            <div className="text-xs font-semibold text-slate-500">
              {tab.label}
            </div>

            <div className="text-2xl font-bold text-slate-900 mt-1">
              {counts[tab.id]}
            </div>

            <div className="text-xs text-slate-400 mt-1">
              akun
            </div>
          </button>
        ))}
      </div>

      {/* HASIL IMPORT */}
      {importResults && (
        <div className="bg-white border border-slate-200 rounded-xl shadow-sm overflow-hidden">
          <div className="p-5 border-b border-slate-100 flex flex-col md:flex-row justify-between gap-3">
            <div>
              <h3 className="font-bold text-slate-800">
                Hasil Import Excel
              </h3>

              <p className="text-sm text-slate-500 mt-1">
                Total {importResults.length} baris diproses.
              </p>
            </div>

            <button
              onClick={() => setImportResults(null)}
              className="text-sm text-slate-500 hover:text-slate-800"
            >
              Tutup hasil
            </button>
          </div>

          <div className="grid grid-cols-2 gap-3 p-5">
            <div className="rounded-lg bg-emerald-50 border border-emerald-100 p-4">
              <div className="flex items-center gap-2 text-emerald-700 text-sm font-semibold">
                <CheckCircle2 size={17} /> Berhasil
              </div>

              <div className="text-2xl font-bold text-emerald-800 mt-1">
                {successCount}
              </div>
            </div>

            <div className="rounded-lg bg-red-50 border border-red-100 p-4">
              <div className="flex items-center gap-2 text-red-700 text-sm font-semibold">
                <AlertCircle size={17} /> Gagal
              </div>

              <div className="text-2xl font-bold text-red-800 mt-1">
                {failCount}
              </div>
            </div>
          </div>

          <div className="overflow-x-auto">
            <table className="w-full text-left whitespace-nowrap">
              <thead className="bg-slate-50 text-xs uppercase text-slate-500">
                <tr>
                  <th className="px-5 py-3">Baris Excel</th>
                  <th className="px-5 py-3">Nama</th>
                  <th className="px-5 py-3">Username</th>
                  <th className="px-5 py-3">Status</th>
                  <th className="px-5 py-3">Keterangan</th>
                </tr>
              </thead>

              <tbody className="divide-y divide-slate-100 text-sm">
                {importResults.map((item, index) => (
                  <tr key={`${item.row}-${index}`}>
                    <td className="px-5 py-3 text-slate-500">
                      {item.row}
                    </td>

                    <td className="px-5 py-3 font-medium text-slate-800">
                      {item.nama || '-'}
                    </td>

                    <td className="px-5 py-3 text-slate-600">
                      {item.username || '-'}
                    </td>

                    <td className="px-5 py-3">
                      {item.status === 'BERHASIL' ? (
                        <span className="text-emerald-700 bg-emerald-50 px-2 py-1 rounded-md text-xs font-bold">
                          BERHASIL
                        </span>
                      ) : (
                        <span className="text-red-700 bg-red-50 px-2 py-1 rounded-md text-xs font-bold">
                          GAGAL
                        </span>
                      )}
                    </td>

                    <td className="px-5 py-3 text-slate-600">
                      {item.message}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      )}

      {/* DAFTAR PENGGUNA */}
      <div className="bg-white border border-slate-200 rounded-xl shadow-sm overflow-hidden">
        <div className="p-4 md:p-5 border-b border-slate-100 space-y-4">
          <div className="flex flex-col md:flex-row md:items-center justify-between gap-3">
            <div>
              <h3 className="font-bold text-slate-800">
                Daftar Pengguna
              </h3>

              <p className="text-sm text-slate-500 mt-1">
                Menampilkan {filteredUsers.length} dari {users.length} akun.
              </p>
            </div>

            <button
              onClick={fetchUsers}
              disabled={loading || importing}
              className="flex items-center justify-center gap-2 border border-slate-200 hover:bg-slate-50 text-slate-600 px-3 py-2 rounded-lg text-sm font-medium disabled:opacity-50"
            >
              <RefreshCw
                size={15}
                className={loading ? 'animate-spin' : ''}
              />
              Refresh
            </button>
          </div>

          <div className="flex flex-col lg:flex-row gap-3 lg:items-center justify-between">
            <div className="flex gap-2 overflow-x-auto pb-1">
              {TABS.map(tab => (
                <button
                  key={tab.id}
                  onClick={() => setActiveTab(tab.id)}
                  className={`shrink-0 px-3 py-2 rounded-lg text-sm font-semibold transition-colors ${
                    activeTab === tab.id
                      ? 'bg-emerald-600 text-white'
                      : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
                  }`}
                >
                  {tab.label}

                  <span className="ml-2 text-xs opacity-75">
                    {counts[tab.id]}
                  </span>
                </button>
              ))}
            </div>

            <div className="relative w-full lg:w-72 shrink-0">
              <Search
                size={17}
                className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400"
              />

              <input
                type="text"
                value={search}
                onChange={e => setSearch(e.target.value)}
                placeholder="Cari nama atau username..."
                className="w-full border border-slate-300 rounded-lg pl-9 pr-3 py-2 text-sm focus:outline-none focus:border-emerald-500"
              />
            </div>
          </div>
        </div>

        {/* TABEL */}
        <div className="overflow-x-auto">
          <table className="w-full text-left border-collapse whitespace-nowrap">
            <thead>
              <tr className="border-b border-slate-200 text-slate-500 text-xs font-semibold uppercase tracking-wider bg-slate-50">
                <th className="px-5 py-4">No.</th>
                <th className="px-5 py-4">Pengguna</th>
                <th className="px-5 py-4">Username</th>
                <th className="px-5 py-4">Role</th>
                <th className="px-5 py-4">Kelas</th>
                <th className="px-5 py-4">Tanggal Lahir</th>
                <th className="px-5 py-4 text-right">Aksi</th>
              </tr>
            </thead>

            <tbody className="divide-y divide-slate-100">
              {loading ? (
                <tr>
                  <td colSpan={7} className="px-5 py-14 text-center text-slate-500">
                    <Loader2 size={25} className="animate-spin mx-auto mb-2 text-emerald-600" />
                    Memuat data pengguna...
                  </td>
                </tr>
              ) : filteredUsers.length === 0 ? (
                <tr>
                  <td colSpan={7} className="px-5 py-14 text-center">
                    <Users size={30} className="mx-auto text-slate-300 mb-2" />

                    <div className="font-semibold text-slate-600">
                      Tidak ada pengguna ditemukan
                    </div>

                    <div className="text-sm text-slate-400 mt-1">
                      Coba ganti tab atau kata pencarian.
                    </div>
                  </td>
                </tr>
              ) : (
                filteredUsers.map((user, index) => (
                  <tr
                    key={user.id}
                    className="hover:bg-emerald-50/30 transition-colors group"
                  >
                    <td className="px-5 py-4 text-sm text-slate-400">
                      {index + 1}
                    </td>

                    <td className="px-5 py-4">
                      <div className="flex items-center gap-3">
                        <div className="w-9 h-9 rounded-full bg-slate-100 text-slate-600 flex items-center justify-center font-bold text-xs border border-slate-200">
                          {user.nama.charAt(0).toUpperCase()}
                        </div>

                        <div>
                          <div className="font-semibold text-slate-800 text-sm">
                            {user.nama}
                          </div>

                          <div className="text-xs text-slate-400">
                            Dibuat {formatDate(user.createdAt)}
                          </div>
                        </div>
                      </div>
                    </td>

                    <td className="px-5 py-4 text-slate-600 text-sm font-medium">
                      {user.username}
                    </td>

                    <td className="px-5 py-4">
                      {getRoleBadge(user.role)}
                    </td>

                    <td className="px-5 py-4 text-sm text-slate-600">
                      {user.role === 'PESERTA' ? user.gradeLevel || '-' : '-'}
                    </td>

                    <td className="px-5 py-4 text-sm text-slate-600">
                      {user.role === 'PESERTA'
                        ? formatDate(user.tanggalLahir)
                        : '-'}
                    </td>

                    <td className="px-5 py-4">
                      <div className="flex items-center justify-end gap-2">
                        <button
                          onClick={() => handleEditClick(user)}
                          title="Edit pengguna"
                          className="p-2 text-slate-400 hover:text-emerald-600 hover:bg-emerald-50 rounded-lg transition-colors"
                        >
                          <Pencil size={16} />
                        </button>

                        <button
                          onClick={() => handleHapusUser(user.id, user.nama)}
                          title="Hapus pengguna"
                          className="p-2 text-slate-400 hover:text-red-600 hover:bg-red-50 rounded-lg transition-colors"
                        >
                          <Trash2 size={16} />
                        </button>
                      </div>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* MODAL TAMBAH / EDIT */}
      {isModalOpen && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/50 backdrop-blur-sm">
          <div className="bg-white rounded-2xl shadow-xl w-full max-w-lg max-h-[90vh] overflow-y-auto">
            <div className="flex items-center justify-between p-6 border-b border-slate-100">
              <div>
                <h3 className="text-lg font-bold text-slate-800">
                  {editingId ? 'Edit Pengguna' : 'Tambah Pengguna Baru'}
                </h3>

                <p className="text-xs text-slate-400 mt-1">
                  Lengkapi informasi akun di bawah ini.
                </p>
              </div>

              <button
                onClick={() => setIsModalOpen(false)}
                className="text-slate-400 hover:text-slate-600 hover:bg-slate-100 p-2 rounded-lg"
              >
                <X size={20} />
              </button>
            </div>

            <form onSubmit={handleSubmit} className="p-6 space-y-4">
              {formError && (
                <div className="bg-red-50 text-red-700 p-3 rounded-lg text-sm border border-red-100">
                  {formError}
                </div>
              )}

              <div>
                <label className="block text-sm font-medium text-slate-700 mb-1">
                  Nama Lengkap
                </label>

                <input
                  type="text"
                  required
                  value={formData.nama}
                  onChange={e => setFormData({
                    ...formData,
                    nama: e.target.value
                  })}
                  className="w-full border border-slate-300 rounded-lg px-3 py-2.5 text-sm focus:outline-none focus:border-emerald-500"
                  placeholder="Misal: Budi Santoso"
                />
              </div>

              <div>
                <label className="block text-sm font-medium text-slate-700 mb-1">
                  Username
                </label>

                <input
                  type="text"
                  required
                  value={formData.username}
                  onChange={e => setFormData({
                    ...formData,
                    username: e.target.value
                  })}
                  className="w-full border border-slate-300 rounded-lg px-3 py-2.5 text-sm focus:outline-none focus:border-emerald-500"
                  placeholder="Misal: budi123"
                />
              </div>

              <div>
                <label className="block text-sm font-medium text-slate-700 mb-1">
                  Password {editingId && (
                    <span className="text-slate-400 font-normal">
                      (Kosongkan jika tidak diubah)
                    </span>
                  )}
                </label>

                <input
                  type="password"
                  required={!editingId}
                  minLength={6}
                  value={formData.password}
                  onChange={e => setFormData({
                    ...formData,
                    password: e.target.value
                  })}
                  className="w-full border border-slate-300 rounded-lg px-3 py-2.5 text-sm focus:outline-none focus:border-emerald-500"
                  placeholder="Minimal 6 karakter"
                />
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div>
                  <label className="block text-sm font-medium text-slate-700 mb-1">
                    Role
                  </label>

                  <select
                    value={formData.role}
                    onChange={e => setFormData({
                      ...formData,
                      role: e.target.value
                    })}
                    className="w-full border border-slate-300 rounded-lg px-3 py-2.5 text-sm bg-white focus:outline-none focus:border-emerald-500"
                  >
                    <option value="PESERTA">Peserta</option>
                    <option value="GURU">Guru</option>
                    <option value="PROKTOR">Proktor</option>
                    <option value="ADMIN">Admin</option>
                  </select>
                </div>

                <div>
                  <label className="block text-sm font-medium text-slate-700 mb-1">
                    Tingkat Kelas
                  </label>

                  <select
                    disabled={formData.role !== 'PESERTA'}
                    value={formData.gradeLevel}
                    onChange={e => setFormData({
                      ...formData,
                      gradeLevel: e.target.value
                    })}
                    className="w-full border border-slate-300 rounded-lg px-3 py-2.5 text-sm bg-white disabled:bg-slate-100 disabled:text-slate-400"
                  >
                    <option value="X">Kelas X</option>
                    <option value="XI">Kelas XI</option>
                    <option value="XII">Kelas XII</option>
                    <option value="X_3">Kelas X-3</option>     {/* ✅ Tambahan */}
                    <option value="XI_3">Kelas XI-3</option>   {/* ✅ Tambahan */}
                  </select>
                </div>
              </div>

              {formData.role === 'PESERTA' && (
                <div>
                  <label className="block text-sm font-medium text-slate-700 mb-1">
                    Tanggal Lahir
                  </label>

                  <input
                    type="date"
                    required
                    value={formData.tanggalLahir}
                    onChange={e => setFormData({
                      ...formData,
                      tanggalLahir: e.target.value
                    })}
                    className="w-full border border-slate-300 rounded-lg px-3 py-2.5 text-sm focus:outline-none focus:border-emerald-500"
                  />
                </div>
              )}

              <div className="pt-4 flex items-center justify-end gap-3 border-t border-slate-100">
                <button
                  type="button"
                  onClick={() => setIsModalOpen(false)}
                  className="px-4 py-2.5 text-sm font-medium text-slate-600 hover:bg-slate-100 rounded-lg"
                >
                  Batal
                </button>

                <button
                  type="submit"
                  disabled={isSubmitting}
                  className="flex items-center gap-2 px-5 py-2.5 text-sm font-medium text-white bg-emerald-600 hover:bg-emerald-700 rounded-lg disabled:opacity-60"
                >
                  {isSubmitting && (
                    <Loader2 size={16} className="animate-spin" />
                  )}

                  {isSubmitting
                    ? 'Menyimpan...'
                    : editingId
                      ? 'Simpan Perubahan'
                      : 'Simpan Pengguna'}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* STATUS IMPORT */}
      {importing && (
        <div className="fixed bottom-5 right-5 z-40 bg-slate-900 text-white rounded-xl shadow-xl px-5 py-4 flex items-center gap-3">
          <Loader2 size={20} className="animate-spin" />

          <div>
            <div className="font-semibold text-sm">
              Import sedang diproses
            </div>

            <div className="text-xs text-slate-300 mt-1">
              Mohon jangan tutup halaman ini.
            </div>
          </div>
        </div>
      )}
    </div>
  )
}