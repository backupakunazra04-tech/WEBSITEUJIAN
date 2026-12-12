'use client'

import { useState, useEffect, useRef, useCallback } from 'react'
import {
  Activity,
  ShieldAlert,
  MonitorPlay,
  CheckCircle,
  RefreshCw,
  Key,
  Play,
  Unlock,
  History,
  X,
} from 'lucide-react'

type Schedule = {
  id: string
  gradeLevel: string
  status: string
  token: string
  subject: {
    nama: string
  }
}

type Participant = {
  id: string
  status: string
  user: {
    nama: string
    gradeLevel: string | null
  } | null
  schedule: {
    subject: {
      nama: string
    }
  } | null
  totalPelanggaran: number
  lastViolationDetail?: string | null
}

export default function ProktorDashboard() {
  const [schedules, setSchedules] = useState<Schedule[]>([])
  const [participants, setParticipants] = useState<Participant[]>([])
  const [loading, setLoading] = useState(true)
  const [refreshing, setRefreshing] = useState(false)
  const [lastUpdated, setLastUpdated] = useState<Date | null>(null)

  // State untuk Modal Riwayat
  const [isHistoryModalOpen, setIsHistoryModalOpen] = useState(false)
  const [selectedParticipant, setSelectedParticipant] = useState<Participant | null>(null)
  const [historyData, setHistoryData] = useState<any[]>([])
  const [loadingHistory, setLoadingHistory] = useState(false)

  const prevViolationsRef = useRef<Map<string, number>>(new Map())
  const isFetchingRef = useRef(false)
  const isMountedRef = useRef(false)

  const playAlertSound = useCallback(() => {
    try {
      const AudioContextClass =
        window.AudioContext ||
        (window as any).webkitAudioContext

      if (!AudioContextClass) return

      const ctx = new AudioContextClass()
      const osc = ctx.createOscillator()
      const gain = ctx.createGain()

      osc.type = 'sine'
      osc.frequency.setValueAtTime(800, ctx.currentTime)
      osc.frequency.exponentialRampToValueAtTime(
        1200,
        ctx.currentTime + 0.1
      )

      gain.gain.setValueAtTime(0.5, ctx.currentTime)
      gain.gain.exponentialRampToValueAtTime(
        0.01,
        ctx.currentTime + 0.5
      )

      osc.connect(gain)
      gain.connect(ctx.destination)

      osc.start()
      osc.stop(ctx.currentTime + 0.5)

      osc.onended = () => {
        ctx.close().catch(() => {})
      }
    } catch (error) {
      console.log('Audio belum diizinkan oleh browser.', error)
    }
  }, [])

  const fetchSchedules = useCallback(async () => {
    try {
      const res = await fetch('/api/proktor/schedules', {
        cache: 'no-store',
      })

      if (!res.ok) return

      const data = await res.json()

      if (isMountedRef.current && Array.isArray(data.schedules)) {
        setSchedules(data.schedules)
      }
    } catch (error) {
      console.error('Gagal mengambil jadwal:', error)
    }
  }, [])

  const fetchParticipants = useCallback(async (manual = false) => {
    if (isFetchingRef.current) return
    if (document.hidden && !manual) return

    isFetchingRef.current = true

    if (manual && isMountedRef.current) {
      setRefreshing(true)
    }

    try {
      const res = await fetch('/api/proktor/monitoring', {
        cache: 'no-store',
      })

      if (!res.ok) {
        throw new Error('Gagal mengambil data monitoring')
      }

      const data = await res.json()

      if (!Array.isArray(data.participants)) {
        throw new Error('Format data monitoring tidak valid')
      }

      if (!isMountedRef.current) return

      const newParticipants: Participant[] = data.participants

      const currentViolations = new Map<string, number>()
      let hasNewViolation = false

      for (const participant of newParticipants) {
        const count = participant.totalPelanggaran || 0
        currentViolations.set(participant.id, count)

        const previousCount = prevViolationsRef.current.get(
          participant.id
        )

        if (
          previousCount !== undefined &&
          count > previousCount
        ) {
          hasNewViolation = true
        }
      }

      setParticipants(newParticipants)
      setLastUpdated(new Date())

      prevViolationsRef.current = currentViolations

      if (hasNewViolation) {
        playAlertSound()
      }
    } catch (error) {
      console.error('Gagal mengambil monitoring:', error)
    } finally {
      isFetchingRef.current = false

      if (isMountedRef.current) {
        setRefreshing(false)
      }
    }
  }, [playAlertSound])

  useEffect(() => {
    isMountedRef.current = true

    const initialize = async () => {
      await Promise.all([
        fetchSchedules(),
        fetchParticipants(),
      ])

      if (isMountedRef.current) {
        setLoading(false)
      }
    }

    initialize()

    const interval = window.setInterval(() => {
      if (!document.hidden) {
        fetchParticipants()
      }
    }, 10000)

    const handleVisibilityChange = () => {
      if (!document.hidden) {
        fetchParticipants()
        fetchSchedules()
      }
    }

    document.addEventListener(
      'visibilitychange',
      handleVisibilityChange
    )

    return () => {
      isMountedRef.current = false
      window.clearInterval(interval)

      document.removeEventListener(
        'visibilitychange',
        handleVisibilityChange
      )
    }
  }, [fetchSchedules, fetchParticipants])

  const handleRilisToken = async (
    scheduleId: string,
    action: string
  ) => {
    const konfirmasi = window.confirm(
      action === 'AKTIFKAN'
        ? 'Rilis token dan aktifkan ujian ini sekarang?'
        : 'Hentikan ujian ini? Peserta tidak bisa lagi masuk.'
    )

    if (!konfirmasi) return

    try {
      const res = await fetch('/api/proktor/token', {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          scheduleId,
          action,
        }),
      })

      if (res.ok) {
        await fetchSchedules()
        await fetchParticipants()
      } else {
        const data = await res.json().catch(() => ({}))
        alert(data.error || 'Gagal mengubah status ujian')
      }
    } catch (error) {
      alert('Terjadi kesalahan jaringan')
    }
  }

  const handleBukaKunci = async (
    participantId: string,
    nama: string
  ) => {
    const konfirmasi = window.confirm(
      `Buka kunci ujian untuk "${nama}"? Siswa bisa melanjutkan ujiannya.`
    )

    if (!konfirmasi) return

    try {
      const res = await fetch('/api/proktor/reset', {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          id: participantId,
        }),
      })

      if (res.ok) {
        await fetchParticipants(true)
      } else {
        const data = await res.json().catch(() => ({}))
        alert(data.error || 'Gagal membuka kunci peserta')
      }
    } catch (error) {
      alert('Terjadi kesalahan jaringan')
    }
  }

  const handleSelesaikanUjian = async (participantId: string, nama: string) => {
    const konfirmasi = window.confirm(
      `Selesaikan ujian untuk "${nama}"? Nilai akan dihitung dan siswa tidak bisa melanjutkan ujian.`
    )
    if (!konfirmasi) return

    try {
      const res = await fetch('/api/proktor/selesaikan', {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ participantId }),
      })

      const data = await res.json()

      if (res.ok) {
        alert(`Ujian "${nama}" selesai dengan skor ${data.skor || 0}.`)
        await fetchParticipants(true)
      } else {
        alert(data.error || 'Gagal menyelesaikan ujian.')
      }
    } catch (error) {
      alert('Terjadi kesalahan jaringan.')
    }
  }

  const handleOpenHistory = async (participant: Participant) => {
    setSelectedParticipant(participant)
    setIsHistoryModalOpen(true)
    setLoadingHistory(true)
    setHistoryData([])

    try {
      const res = await fetch(`/api/proktor/violations?participantId=${participant.id}`)
      const data = await res.json()
      if (res.ok) {
        setHistoryData(data.violations || [])
      } else {
        alert(data.error || 'Gagal mengambil riwayat.')
      }
    } catch (error) {
      alert('Terjadi kesalahan jaringan.')
    } finally {
      setLoadingHistory(false)
    }
  }

  const countPelanggaran = (participant: Participant) => {
    return participant.totalPelanggaran || 0
  }

  const handleRefresh = async () => {
    await Promise.all([
      fetchSchedules(),
      fetchParticipants(true),
    ])
  }

  return (
    <div className="min-h-screen bg-[#F8FAFC] pb-12">
      <div className="max-w-5xl mx-auto space-y-6 pt-6 px-4 md:px-8">

        {/* HEADER MODERN */}
        <div className="flex flex-col sm:flex-row sm:justify-between sm:items-center gap-4 bg-white p-6 rounded-2xl shadow-sm border border-slate-200">
          <div>
            <h1 className="text-2xl font-bold text-slate-900 flex items-center gap-2">
              <Activity className="text-emerald-600" /> Dashboard Proktor
            </h1>
            <p className="text-sm text-slate-500 mt-1">
              Pantau jalannya ujian dan kelola peserta secara real-time.
            </p>
          </div>

          <div className="flex items-center gap-3">
            <div className="text-xs text-slate-400 flex items-center gap-2 bg-slate-50 px-3 py-2 rounded-lg border border-slate-200">
              <RefreshCw
                size={12}
                className={refreshing ? 'animate-spin text-emerald-500' : 'text-emerald-500'}
              />
              Update: {lastUpdated ? lastUpdated.toLocaleTimeString('id-ID') : 'Menghubungkan...'}
            </div>

            <button
              onClick={handleRefresh}
              disabled={refreshing}
              className="flex items-center gap-2 bg-emerald-600 hover:bg-emerald-700 disabled:opacity-50 text-white px-4 py-2 rounded-lg text-sm font-semibold transition-colors shadow-sm"
            >
              <RefreshCw size={16} className={refreshing ? 'animate-spin' : ''} />
              Refresh
            </button>
          </div>
        </div>

        {/* KONTROL JADWAL (Horizontal) */}
        <div className="bg-white p-6 rounded-2xl shadow-sm border border-slate-200">
          <h2 className="font-bold text-slate-800 mb-4 flex items-center gap-2 border-b pb-3">
            <MonitorPlay size={18} className="text-emerald-600" /> Kontrol Ujian
          </h2>
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
            {loading ? (
              <p className="text-sm text-slate-500 col-span-full text-center py-4">Memuat jadwal...</p>
            ) : schedules.length === 0 ? (
              <p className="text-sm text-slate-500 col-span-full text-center py-4">Belum ada jadwal ujian.</p>
            ) : (
              schedules.map((sch) => (
                <div key={sch.id} className="border border-slate-200 rounded-xl p-4 bg-slate-50 relative overflow-hidden">
                  <div className="flex justify-between items-start mb-3">
                    <div>
                      <p className="font-bold text-slate-800">{sch.subject.nama}</p>
                      <p className="text-xs text-slate-500">Kelas {sch.gradeLevel}</p>
                    </div>
                    <span className={`text-[10px] font-bold px-2 py-1 rounded-md border ${
                      sch.status === 'AKTIF' ? 'bg-emerald-100 text-emerald-700 border-emerald-200' : 'bg-slate-200 text-slate-600 border-slate-300'
                    }`}>
                      {sch.status}
                    </span>
                  </div>

                  {sch.status === 'AKTIF' ? (
                    <div className="space-y-2">
                      <div className="bg-white border border-emerald-200 rounded-lg p-2 text-center font-mono font-bold text-lg text-emerald-700 flex items-center justify-center gap-2">
                        <Key size={14} className="text-emerald-500" /> {sch.token}
                      </div>
                      <button
                        onClick={() => handleRilisToken(sch.id, 'SELESAIKAN')}
                        className="w-full py-1.5 bg-red-100 text-red-600 rounded-lg text-xs font-semibold hover:bg-red-200 transition-colors border border-red-200"
                      >
                        Hentikan Ujian
                      </button>
                    </div>
                  ) : sch.status === 'DRAFT' ? (
                    <button
                      onClick={() => handleRilisToken(sch.id, 'AKTIFKAN')}
                      className="w-full py-2 bg-emerald-600 hover:bg-emerald-700 text-white rounded-lg text-xs font-semibold transition-all shadow-sm flex items-center justify-center gap-2"
                    >
                      <Play size={14} /> Rilis Token
                    </button>
                  ) : null}
                </div>
              ))
            )}
          </div>
        </div>

        {/* TABEL MONITORING UTAMA */}
        <div className="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden flex flex-col">
          <div className="p-5 border-b border-slate-200 bg-slate-50 flex justify-between items-center gap-3">
            <h2 className="font-bold text-slate-800 flex items-center gap-2">
              <Activity size={18} className="text-emerald-600" /> Live Monitoring Peserta
            </h2>
            <span className="bg-emerald-100 text-emerald-700 text-xs font-bold px-3 py-1 rounded-full border border-emerald-200 whitespace-nowrap">
              {participants.length} Peserta
            </span>
          </div>

          <div className="overflow-x-auto">
            <table className="w-full text-left border-collapse whitespace-nowrap">
              <thead>
                <tr className="border-b border-slate-200 text-slate-500 text-xs font-semibold uppercase tracking-wider bg-slate-50/50">
                  <th className="px-6 py-4">Nama Peserta</th>
                  <th className="px-6 py-4">Kelas</th>
                  <th className="px-6 py-4">Mapel</th>
                  <th className="px-6 py-4 text-center">Status</th>
                  <th className="px-6 py-4 text-right">Aksi</th>
                </tr>
              </thead>

              <tbody className="divide-y divide-slate-100">
                {loading ? (
                  <tr>
                    <td colSpan={5} className="px-6 py-12 text-center text-slate-500 animate-pulse">
                      Menghubungkan...
                    </td>
                  </tr>
                ) : participants.length === 0 ? (
                  <tr>
                    <td colSpan={5} className="px-6 py-16 text-center text-slate-500">
                      <MonitorPlay size={40} className="mx-auto text-slate-300 mb-3" />
                      Belum ada peserta yang masuk ujian.
                    </td>
                  </tr>
                ) : (
                  participants.map((p) => {
                    const totalPelanggaran = countPelanggaran(p)
                    const namaPeserta = p.user?.nama || 'Siswa (Dihapus)'
                    const kelasPeserta = p.user?.gradeLevel || '-'
                    const mapelPeserta = p.schedule?.subject?.nama || 'Mapel (Dihapus)'

                    return (
                      <tr key={p.id} className="hover:bg-slate-50 transition-colors">
                        <td className="px-6 py-4 font-semibold text-slate-800">{namaPeserta}</td>
                        <td className="px-6 py-4 text-sm text-slate-600">{kelasPeserta}</td>
                        <td className="px-6 py-4 text-sm text-slate-600">{mapelPeserta}</td>
                        <td className="px-6 py-4 text-center">
                          {p.status === 'SELESAI' ? (
                            <span className="inline-flex items-center gap-1.5 bg-slate-100 text-slate-600 px-3 py-1.5 rounded-lg text-xs font-bold border border-slate-300">
                              <CheckCircle size={14} /> Selesai
                            </span>
                          ) : p.status === 'DIHENTIKAN' ? (
                            <div className="flex flex-col items-center gap-1.5">
                              <span className="inline-flex items-center gap-1.5 bg-red-600 text-white px-3 py-1.5 rounded-lg text-xs font-bold shadow-sm">
                                <ShieldAlert size={14} /> Dihentikan
                              </span>
                              {p.lastViolationDetail ? (
                                <div className="bg-red-50 border border-red-200 text-red-700 text-[11px] px-2 py-1 rounded-md max-w-[180px] text-center leading-tight">
                                  <span className="font-semibold block">Alasan:</span>
                                  {p.lastViolationDetail}
                                </div>
                              ) : (
                                <span className="text-[11px] text-red-600 italic">Pelanggaran berulang</span>
                              )}
                            </div>
                          ) : totalPelanggaran >= 5 ? (
                            <div className="flex flex-col items-center gap-1">
                              <span className="inline-flex items-center gap-1.5 bg-red-100 text-red-700 px-3 py-1.5 rounded-lg text-xs font-bold border border-red-300 animate-pulse">
                                <ShieldAlert size={14} /> {totalPelanggaran} Pelanggaran
                              </span>
                              {p.lastViolationDetail && (
                                <span className="text-[10px] text-red-600 italic max-w-[150px] text-center">
                                  Terakhir: {p.lastViolationDetail}
                                </span>
                              )}
                            </div>
                          ) : (
                            <span className="inline-flex items-center gap-1.5 bg-emerald-50 text-emerald-700 px-3 py-1.5 rounded-lg text-xs font-bold border border-emerald-200">
                              <CheckCircle size={14} /> Sedang Ujian
                            </span>
                          )}
                        </td>

                        <td className="px-6 py-4 text-right">
                          <button
                            onClick={() => handleOpenHistory(p)}
                            className="p-2 text-slate-400 hover:text-purple-600 hover:bg-purple-50 rounded-lg transition-colors border border-transparent hover:border-purple-200 mr-1"
                            title="Lihat Riwayat Aktivitas"
                          >
                            <History size={18} />
                          </button>

                          {p.status === 'DIHENTIKAN' && (
                            <button
                              onClick={() => handleBukaKunci(p.id, namaPeserta)}
                              className="p-2 text-slate-400 hover:text-emerald-600 hover:bg-emerald-50 rounded-lg transition-colors border border-transparent hover:border-emerald-200"
                              title="Buka Kunci"
                            >
                              <Unlock size={18} />
                            </button>
                          )}
                          
                          {p.status === 'SEDANG_UJIAN' && (
                            <button
                              onClick={() => handleSelesaikanUjian(p.id, namaPeserta)}
                              className="p-2 text-slate-400 hover:text-blue-600 hover:bg-blue-50 rounded-lg transition-colors border border-transparent hover:border-blue-200"
                              title="Selesaikan Ujian"
                            >
                              <CheckCircle size={18} />
                            </button>
                          )}
                        </td>
                      </tr>
                    )
                  })
                )}
              </tbody>
            </table>
          </div>
        </div>

        {/* PERINGATAN */}
        <div className="bg-red-50 border-l-4 border-red-500 p-5 rounded-r-xl shadow-sm flex gap-4 items-start">
          <div className="p-2 bg-red-100 rounded-full shrink-0">
            <ShieldAlert size={20} className="text-red-600" />
          </div>
          <div>
            <h3 className="font-bold text-red-800 mb-1">Perhatian Proktor</h3>
            <p className="text-sm text-red-700 leading-relaxed">
              Peserta yang mendapatkan <strong>5 Pelanggaran</strong> akan otomatis dihentikan ujiannya oleh sistem. 
              Jika siswa terlanjur keluar atau ingin mengulang, klik ikon Gembok Terbuka (Unlock) agar mereka bisa login kembali.
            </p>
          </div>
        </div>
      </div>

      {/* MODAL RIWAYAT */}
      {isHistoryModalOpen && selectedParticipant && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/50 backdrop-blur-sm">
          <div className="bg-white rounded-2xl shadow-xl w-full max-w-2xl max-h-[80vh] flex flex-col overflow-hidden">
            <div className="flex items-center justify-between p-5 border-b border-slate-100 bg-slate-50">
              <div>
                <h3 className="font-bold text-lg text-slate-800">
                  Riwayat Aktivitas: {selectedParticipant.user?.nama}
                </h3>
                <p className="text-sm text-slate-500">
                  Kelas {selectedParticipant.user?.gradeLevel} | Mapel: {selectedParticipant.schedule?.subject?.nama}
                </p>
              </div>
              <button
                onClick={() => setIsHistoryModalOpen(false)}
                className="p-2 text-slate-400 hover:text-slate-600 hover:bg-slate-200 rounded-lg"
              >
                <X size={20} />
              </button>
            </div>

            <div className="flex-1 overflow-y-auto p-5">
              {loadingHistory ? (
                <div className="flex flex-col items-center justify-center py-10">
                  <RefreshCw size={24} className="animate-spin text-emerald-600 mb-2" />
                  <p className="text-slate-500">Memuat riwayat...</p>
                </div>
              ) : historyData.length === 0 ? (
                <div className="text-center py-10 text-slate-500">
                  <ShieldAlert size={40} className="mx-auto text-slate-300 mb-3" />
                  <p>Tidak ada pelanggaran yang tercatat untuk siswa ini.</p>
                </div>
              ) : (
                <div className="space-y-3">
                  {historyData.map((v) => (
                    <div key={v.id} className="flex items-start gap-3 p-3 rounded-xl border border-slate-200 bg-slate-50">
                      <div className={`p-2 rounded-full shrink-0 ${v.level === 'PELANGGARAN' ? 'bg-red-100 text-red-600' : 'bg-amber-100 text-amber-600'}`}>
                        <ShieldAlert size={16} />
                      </div>
                      <div className="flex-1">
                        <div className="flex justify-between items-start">
                          <p className="font-semibold text-slate-800">{v.detail || v.tipe}</p>
                          <span className="text-xs text-slate-500">
                            {new Date(v.createdAt).toLocaleString('id-ID', {
                              dateStyle: 'medium',
                              timeStyle: 'short',
                            })}
                          </span>
                        </div>
                        <div className="flex gap-2 mt-1">
                          <span className={`text-[10px] font-bold px-2 py-0.5 rounded ${v.level === 'PELANGGARAN' ? 'bg-red-100 text-red-700' : 'bg-amber-100 text-amber-700'}`}>
                            {v.level}
                          </span>
                          <span className="text-[10px] font-semibold text-slate-500 bg-slate-200 px-2 py-0.5 rounded">
                            {v.tipe}
                          </span>
                        </div>
                      </div>
                    </div>
                  ))}
                </div>
              )}
            </div>

            <div className="p-4 border-t border-slate-100 bg-slate-50 text-right">
              <button
                onClick={() => setIsHistoryModalOpen(false)}
                className="px-5 py-2 bg-slate-800 hover:bg-slate-900 text-white text-sm font-medium rounded-lg"
              >
                Tutup
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  )
}