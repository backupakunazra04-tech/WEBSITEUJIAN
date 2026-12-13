'use client'

import { useState, useEffect, useRef, useCallback, Suspense } from 'react'
import { useParams, useRouter } from 'next/navigation'
import {
  Key,
  Clock,
  ShieldCheck,
  CheckCircle,
  ShieldAlert,
  List,
  WifiOff,
  ChevronLeft,
  ChevronRight,
} from 'lucide-react'

// =========================================
// TIPE DATA (TYPES & INTERFACES)
// =========================================

interface Option {
  id: string
  teks: string
  gambarUrl?: string
}

interface Question {
  id: string
  teks: string
  tipe: 'ESSAY' | 'BENAR_SALAH' | 'PG' | 'PG_MULTI'
  stimulus?: string
  gambarUrl?: string
  options: Option[]
}

type SaveStatus = 'idle' | 'saved_local' | 'saving_server' | 'saved_server' | 'error'

// =========================================
// KONSTANTA
// =========================================

const AUTOSAVE_INTERVAL_MS = 5 * 60 * 1000 // 5 Menit
const TAB_SWITCH_WARNING_MS = 10000 // 10 Detik
const BLUR_WARNING_MS = 2000 // 2 Detik

function UjianContent() {
  const params = useParams()
  const router = useRouter()
  const scheduleId = params.id as string

  // State Pra-Ujian
  const [token, setToken] = useState('')
  const [error, setError] = useState('')
  const [isLoading, setIsLoading] = useState(false)
  const [waktuMulai, setWaktuMulai] = useState<Date | null>(null)
  const [countdown, setCountdown] = useState('')
  const [isFetchingJadwal, setIsFetchingJadwal] = useState(true)

  // State Ujian
  const [isUjianDimulai, setIsUjianDimulai] = useState(false)
  const [isSelesai, setIsSelesai] = useState(false)
  const [isDikunci, setIsDikunci] = useState(false)
  const [pesanDikunci, setPesanDikunci] = useState('')
  const [isSubmitting, setIsSubmitting] = useState(false)
  const [saveStatus, setSaveStatus] = useState<SaveStatus>('idle')

  // Data Ujian
  const [participantId, setParticipantId] = useState('')
  const [questions, setQuestions] = useState<Question[]>([])
  const [jawaban, setJawaban] = useState<Record<string, string>>({})
  const [sisaWaktu, setSisaWaktu] = useState(0)
  const [skorAkhir, setSkorAkhir] = useState(0)
  const [deadline, setDeadline] = useState<Date | null>(null)

  // State Anti-Curang & Koneksi
  const [isTabHidden, setIsTabHidden] = useState(false)
  const [isOnline, setIsOnline] = useState(true)
  const [isSidebarOpen, setIsSidebarOpen] = useState(true)

  // Referensi
  const jawabanRef = useRef<Record<string, string>>({})
  const dirtyQuestionsRef = useRef<Set<string>>(new Set())
  const inFlightRef = useRef<boolean>(false)
  const finishInProgressRef = useRef(false)

  // Referensi waktu
  const hiddenStartTimeRef = useRef<number | null>(null)
  const blurStartTimeRef = useRef<number | null>(null)

  const draftKey = participantId ? `draft_jawaban_${scheduleId}_${participantId}` : ''

  // =========================================
  // UTILITAS DRAFT LOKAL
  // =========================================

  const readDraft = (key: string): Record<string, string> => {
    try {
      const raw = localStorage.getItem(key)
      if (!raw) return {}
      const parsed = JSON.parse(raw)
      if (!parsed || typeof parsed !== 'object' || Array.isArray(parsed)) return {}
      return parsed
    } catch {
      return {}
    }
  }

  const writeDraft = (key: string, questionId: string, value: string) => {
    try {
      const draft = readDraft(key)
      draft[questionId] = value
      localStorage.setItem(key, JSON.stringify(draft))
    } catch (error) {
      console.error('Gagal menyimpan draft lokal:', error)
    }
  }

  // =========================================
  // API HANDLERS
  // =========================================

  const flushAnswers = useCallback(async (force = false): Promise<boolean> => {
    if (!navigator.onLine || !participantId || inFlightRef.current) {
      setSaveStatus('error')
      return false
    }
    if (dirtyQuestionsRef.current.size === 0 && !force) return true

    inFlightRef.current = true
    setSaveStatus('saving_server')

    const payload: Record<string, string> = {}
    dirtyQuestionsRef.current.forEach((qId) => {
      payload[qId] = jawabanRef.current[qId] || ''
    })

    try {
      const res = await fetch('/api/peserta/ujian', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ participantId, answers: payload }),
      })

      if (!res.ok) throw new Error('Gagal simpan massal')

      dirtyQuestionsRef.current.clear()
      setSaveStatus('saved_server')
      return true
    } catch (error) {
      console.error('Gagal simpan massal:', error)
      setSaveStatus('error')
      return false
    } finally {
      inFlightRef.current = false
    }
  }, [participantId])

  const catatPelanggaran = useCallback(async (tipe: string, level: string, detail: string) => {
    try {
      await fetch('/api/peserta/pelanggaran', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ participantId, scheduleId, tipe, level, detail }),
      })
    } catch (e) {
      console.error('Gagal catat pelanggaran', e)
    }
  }, [participantId, scheduleId])

  const handleSelesaiUjian = useCallback(async (isAutoSubmit = false) => {
    if (finishInProgressRef.current || isSelesai || !participantId) return

    if (!isAutoSubmit) {
      const belum = questions.filter(q => !jawabanRef.current[q.id]).length
      let pesan = 'Yakin ingin menyelesaikan ujian?'
      if (belum > 0) pesan = `⚠️ MASIH ADA ${belum} SOAL BELUM DIJAWAB!\n\nYakin selesai sekarang?`
      if (!window.confirm(pesan)) return
    }

    finishInProgressRef.current = true
    setIsSubmitting(true)

    try {
      if (!navigator.onLine) throw new Error('Koneksi internet terputus.')

      const allSaved = await flushAnswers(true)
      if (!allSaved) {
        throw new Error('Jawaban belum terkirim ke server. Periksa koneksi internet Anda dan coba lagi.')
      }

      const res = await fetch('/api/peserta/ujian', {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ participantId }),
      })
      const data = await res.json()
      if (!res.ok) throw new Error(data.error || 'Gagal menyelesaikan ujian.')

      if (data.skor !== undefined) setSkorAkhir(data.skor)
      if (draftKey) localStorage.removeItem(draftKey)
      setIsSelesai(true)
    } catch (err: any) {
      alert(err.message || 'Gagal menyelesaikan ujian.')
    } finally {
      finishInProgressRef.current = false
      setIsSubmitting(false)
    }
  }, [participantId, isSelesai, questions, flushAnswers, draftKey])

  // =========================================
  // EFEK SAMPING (USE EFFECTS)
  // =========================================

  // Deteksi Koneksi
  useEffect(() => {
    setIsOnline(navigator.onLine)
    const handleOnline = () => {
      setIsOnline(true)
      void flushAnswers(true)
    }
    const handleOffline = () => setIsOnline(false)
    window.addEventListener('online', handleOnline)
    window.addEventListener('offline', handleOffline)
    return () => {
      window.removeEventListener('online', handleOnline)
      window.removeEventListener('offline', handleOffline)
    }
  }, [flushAnswers])

  // Ambil Info Jadwal
  useEffect(() => {
    let cancelled = false
    const fetchScheduleInfo = async () => {
      try {
        const res = await fetch('/api/peserta/schedules', { cache: 'no-store' })
        const data = await res.json()
        if (!res.ok) throw new Error(data.error)
        if (!cancelled) {
          const current = data.schedules?.find((s: any) => s.id === scheduleId)
          if (current) setWaktuMulai(new Date(current.waktuMulai))
        }
      } catch (error) {
        console.error(error)
      } finally {
        if (!cancelled) setIsFetchingJadwal(false)
      }
    }
    fetchScheduleInfo()
    return () => { cancelled = true }
  }, [scheduleId])

  // Countdown Pra-Ujian
  useEffect(() => {
    if (!waktuMulai) return
    const update = () => {
      const d = waktuMulai.getTime() - Date.now()
      if (d <= 0) {
        setCountdown('')
        return
      }
      const h = Math.floor(d / (1000 * 60 * 60))
      const m = Math.floor((d % (1000 * 60 * 60)) / (1000 * 60))
      const s = Math.floor((d % (1000 * 60)) / 1000)
      setCountdown(`${h}j ${m}m ${s}d`)
    }
    update()
    const i = setInterval(update, 1000)
    return () => clearInterval(i)
  }, [waktuMulai])

  // Timer Ujian
  useEffect(() => {
    if (!isUjianDimulai || isSelesai || isDikunci || !deadline) return
    const t = setInterval(() => {
      const remaining = deadline.getTime() - Date.now()
      setSisaWaktu(Math.max(0, remaining))
    }, 1000)
    return () => clearInterval(t)
  }, [isUjianDimulai, isSelesai, isDikunci, deadline])

  // Auto-submit saat waktu habis
  useEffect(() => {
    if (isUjianDimulai && !isSelesai && !isDikunci && sisaWaktu <= 0) {
      void handleSelesaiUjian(true)
    }
  }, [isUjianDimulai, isSelesai, isDikunci, sisaWaktu, handleSelesaiUjian])

  // Autosave Massal
  useEffect(() => {
    if (!isUjianDimulai || isSelesai || isDikunci) return
    const interval = setInterval(() => { void flushAnswers() }, AUTOSAVE_INTERVAL_MS)
    return () => clearInterval(interval)
  }, [isUjianDimulai, isSelesai, isDikunci, flushAnswers])

  // Deteksi Kecurangan
  useEffect(() => {
    if (!isUjianDimulai || isSelesai || isDikunci || !participantId) return

    const handleBlur = () => { blurStartTimeRef.current = Date.now() }

    const handleFocus = () => {
      if (blurStartTimeRef.current) {
        const duration = Date.now() - blurStartTimeRef.current
        if (duration > BLUR_WARNING_MS) {
          catatPelanggaran('PINDAH_TAB', 'PERINGATAN', 'Membuka aplikasi atau jendela lain')
        }
        blurStartTimeRef.current = null
      }
    }

    const handleVisibilityChange = () => {
      if (document.hidden) {
        hiddenStartTimeRef.current = Date.now()
        setIsTabHidden(true)
      } else {
        setIsTabHidden(false)
        if (hiddenStartTimeRef.current) {
          const duration = Date.now() - hiddenStartTimeRef.current
          const durationSeconds = Math.round(duration / 1000)

          if (duration > TAB_SWITCH_WARNING_MS) {
            catatPelanggaran('PINDAH_TAB', 'PELANGGARAN', `Pindah tab/aplikasi selama ${durationSeconds} detik`)
          } else {
            catatPelanggaran('PINDAH_TAB', 'PERINGATAN', `Layar mati/notifikasi singkat (${durationSeconds} detik)`)
          }
          hiddenStartTimeRef.current = null
        }
      }
    }

    window.addEventListener('blur', handleBlur)
    window.addEventListener('focus', handleFocus)
    document.addEventListener('visibilitychange', handleVisibilityChange)

    return () => {
      window.removeEventListener('blur', handleBlur)
      window.removeEventListener('focus', handleFocus)
      document.removeEventListener('visibilitychange', handleVisibilityChange)
    }
  }, [isUjianDimulai, isSelesai, isDikunci, participantId, catatPelanggaran])

  // Konfirmasi sebelum keluar
  useEffect(() => {
    if (!isUjianDimulai || isSelesai || isDikunci) return

    const handleBeforeUnload = (e: BeforeUnloadEvent) => {
      e.preventDefault()
      e.returnValue = 'Apakah Anda yakin ingin meninggalkan halaman ujian? Jawaban yang belum tersimpan akan hilang.'
      return e.returnValue
    }

    window.addEventListener('beforeunload', handleBeforeUnload)
    return () => window.removeEventListener('beforeunload', handleBeforeUnload)
  }, [isUjianDimulai, isSelesai, isDikunci])

  // =========================================
  // FUNGSI PENDUKUNG LAINNYA
  // =========================================

  const handleMulaiUjian = async (e: React.FormEvent) => {
    e.preventDefault()
    if (isLoading) return
    setError('')
    setIsLoading(true)

    try {
      const res = await fetch('/api/peserta/mulai', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ scheduleId, token }),
      })
      const data = await res.json()
      if (!res.ok) throw new Error(data.error || 'Gagal memulai ujian.')

      const newParticipantId = data.participantId
      const newQuestions: Question[] = data.questions || []
      setParticipantId(newParticipantId)
      setQuestions(newQuestions)

      const jawabanMap: Record<string, string> = {}
      if (Array.isArray(data.jawabanLama)) {
        data.jawabanLama.forEach((a: any) => { jawabanMap[a.questionId] = a.jawaban })
      }

      const key = `draft_jawaban_${scheduleId}_${newParticipantId}`
      const localDraft = readDraft(key)
      const validIds = new Set(newQuestions.map((q) => q.id))

      Object.entries(localDraft).forEach(([qId, val]) => {
        if (validIds.has(qId) && typeof val === 'string') {
          jawabanMap[qId] = val
          dirtyQuestionsRef.current.add(qId)
        }
      })

      jawabanRef.current = jawabanMap
      setJawaban(jawabanMap)

      const serverDeadline = data.deadline || data.waktuSelesai
      const deadlineDate = new Date(serverDeadline)
      setDeadline(deadlineDate)
      setSisaWaktu(Math.max(0, deadlineDate.getTime() - Date.now()))
      setIsUjianDimulai(true)
    } catch (err: any) {
      setError(err.message || 'Terjadi kesalahan.')
    } finally {
      setIsLoading(false)
    }
  }

  const handleJawab = (questionId: string, value: string) => {
    if (isSelesai || isDikunci || isSubmitting) return

    const updated = { ...jawabanRef.current, [questionId]: value }
    jawabanRef.current = updated
    setJawaban(updated)

    if (draftKey) writeDraft(draftKey, questionId, value)
    dirtyQuestionsRef.current.add(questionId)
    setSaveStatus('saved_local')
  }

  const formatWaktu = (ms: number) => {
    const t = Math.floor(ms / 1000)
    const j = Math.floor(t / 3600)
    const m = Math.floor((t % 3600) / 60)
    const d = t % 60
    return `${j.toString().padStart(2, '0')}:${m.toString().padStart(2, '0')}:${d.toString().padStart(2, '0')}`
  }

  // =========================================
  // RENDER UI
  // =========================================

  // 1. Tampilan Jika Dikunci
  if (isDikunci) {
    return (
      <div className="min-h-screen bg-red-50 flex items-center justify-center p-4">
        <div className="bg-white p-6 md:p-8 rounded-3xl shadow-xl w-full max-w-md border border-red-200 text-center">
          <div className="w-16 h-16 md:w-20 md:h-20 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4 md:mb-6">
            <ShieldAlert size={32} className="text-red-600 md:w-10 md:h-10" />
          </div>
          <h1 className="text-xl md:text-2xl font-bold text-red-600 mb-2">Ujian Dihentikan</h1>
          <p className="text-slate-600 text-sm mb-6">{pesanDikunci}</p>
          <button onClick={() => window.location.href = '/login'} className="w-full bg-red-600 hover:bg-red-700 text-white font-bold py-3 rounded-xl shadow-lg transition-all">
            Kembali ke Login
          </button>
        </div>
      </div>
    )
  }

  // 2. Tampilan Jika Selesai
  if (isSelesai) {
    return (
      <div className="min-h-screen bg-slate-50 flex items-center justify-center p-4">
        <div className="bg-white p-6 md:p-8 rounded-3xl shadow-xl w-full max-w-md border border-slate-200 text-center">
          <div className="w-16 h-16 md:w-20 md:h-20 bg-emerald-100 rounded-full flex items-center justify-center mx-auto mb-4 md:mb-6">
            <CheckCircle size={32} className="text-emerald-600 md:w-10 md:h-10" />
          </div>
          <h1 className="text-xl md:text-2xl font-bold text-slate-800 mb-2">Ujian Selesai!</h1>
          <p className="text-slate-500 text-sm mb-6">Jawabanmu sudah tersimpan.</p>
          <div className="bg-emerald-50 border border-emerald-200 rounded-2xl p-4 md:p-6 mb-6 md:mb-8">
            <p className="text-sm font-medium text-emerald-800 mb-1">Skor Sementara (PG & B/S):</p>
            <p className="text-3xl md:text-4xl font-black text-emerald-600">{skorAkhir}</p>
          </div>
          <button onClick={() => router.push('/login')} className="w-full bg-emerald-600 hover:bg-emerald-700 text-white font-bold py-3 rounded-xl shadow-lg transition-all">
            Keluar
          </button>
        </div>
      </div>
    )
  }

  // 3. Tampilan Pra-Ujian (Input Token & Countdown)
  if (!isUjianDimulai) {
    if (isFetchingJadwal) {
      return (
        <div className="min-h-screen flex items-center justify-center bg-slate-50">
          <div className="w-8 h-8 border-4 border-emerald-500 border-t-transparent rounded-full animate-spin" />
        </div>
      )
    }

    return (
      <div className="min-h-screen bg-slate-50 flex items-center justify-center p-4">
        <div className="bg-white p-6 md:p-8 rounded-3xl shadow-xl w-full max-w-md border border-slate-200">
          <div className="w-14 h-14 md:w-16 md:h-16 bg-emerald-100 rounded-2xl flex items-center justify-center mx-auto mb-4 md:mb-6">
            <ShieldCheck size={28} className="text-emerald-600 md:w-8 md:h-8" />
          </div>
          <h1 className="text-xl md:text-2xl font-bold text-center text-slate-800 mb-2">Konfirmasi Ujian</h1>
          <p className="text-center text-slate-500 text-sm mb-6 md:mb-8">Masukkan token dari proktor.</p>

          {countdown && (
            <div className="bg-amber-50 border border-amber-200 p-3 md:p-4 rounded-xl text-center mb-6">
              <p className="text-amber-800 font-medium text-sm mb-1">Ujian belum dimulai:</p>
              <p className="text-2xl md:text-3xl font-mono font-bold text-amber-600">{countdown}</p>
            </div>
          )}

          {error && (
            <div className="bg-red-50 text-red-600 p-3 rounded-xl mb-4 text-sm border border-red-100">
              {error}
            </div>
          )}

          {!countdown && (
            <form onSubmit={handleMulaiUjian} className="space-y-4">
              <div>
                <label className="block text-sm font-medium text-slate-700 mb-1">Token Ujian</label>
                <div className="relative">
                  <Key size={18} className="absolute left-3 top-3 text-slate-400" />
                  <input
                    type="text"
                    required
                    value={token}
                    onChange={(e) => setToken(e.target.value.toUpperCase())}
                    className="w-full border border-slate-300 rounded-xl pl-10 pr-4 py-3 font-mono font-bold tracking-widest text-lg focus:outline-none focus:ring-2 focus:ring-emerald-500 uppercase"
                    placeholder="XXXXXX"
                  />
                </div>
              </div>
              <button
                type="submit"
                disabled={isLoading}
                className="w-full bg-emerald-600 hover:bg-emerald-700 text-white font-bold py-3 text-lg rounded-xl shadow-lg transition-all mt-4 disabled:opacity-50"
              >
                {isLoading ? 'Memvalidasi...' : 'Mulai Ujian'}
              </button>
            </form>
          )}
        </div>
      </div>
    )
  }

  // 4. Tampilan Utama Ujian Berlangsung
  return (
    <div className="min-h-screen bg-slate-100 flex flex-col">
      {!isOnline && (
        <div className="bg-amber-500 text-white text-center py-2 font-bold animate-pulse flex items-center justify-center gap-2 text-sm">
          <WifiOff size={16} /> Koneksi Terputus! Jawaban disimpan di perangkat.
        </div>
      )}

      <header className="bg-white border-b border-slate-200 px-4 md:px-6 py-3 md:py-4 flex justify-between items-center sticky top-0 z-10 shadow-sm">
        <h1 className="font-bold text-sm md:text-lg text-slate-800">Ujian Online</h1>
        <div className="flex items-center gap-2 md:gap-4">
          
          {/* Timer */}
          <div className={`flex items-center gap-1 md:gap-2 px-2 md:px-4 py-1.5 md:py-2 rounded-lg font-mono font-bold border text-sm md:text-base ${sisaWaktu < 300000 ? 'bg-red-50 text-red-700 border-red-200 animate-pulse' : 'bg-emerald-50 text-emerald-700 border-emerald-200'}`}>
            <Clock size={14} className="md:w-4 md:h-4" /> {formatWaktu(sisaWaktu)}
          </div>

          {/* Status Save */}
          <div className={`flex items-center gap-1 px-2 md:px-3 py-1.5 md:py-2 rounded-lg text-xs md:text-sm font-medium border ${
            saveStatus === 'saved_local' ? 'bg-blue-50 text-blue-700 border-blue-200' :
            saveStatus === 'saving_server' ? 'bg-amber-50 text-amber-700 border-amber-200' :
            saveStatus === 'saved_server' ? 'bg-emerald-50 text-emerald-700 border-emerald-200' :
            saveStatus === 'error' ? 'bg-red-50 text-red-700 border-red-200 animate-pulse' :
            'hidden'
          }`}>
            {saveStatus === 'saved_local' && 'Tersimpan di Perangkat'}
            {saveStatus === 'saving_server' && 'Menyimpan ke Server...'}
            {saveStatus === 'saved_server' && 'Tersimpan di Server'}
            {saveStatus === 'error' && 'Gagal Simpan!'}
          </div>

          <button
            onClick={() => handleSelesaiUjian(false)}
            disabled={isSubmitting}
            className="bg-emerald-600 hover:bg-emerald-700 text-white px-3 md:px-4 py-1.5 md:py-2 rounded-lg font-medium transition-colors text-sm md:text-base disabled:opacity-50"
          >
            {isSubmitting ? 'Menyimpan...' : 'Selesai'}
          </button>
        </div>
      </header>

      {isTabHidden && (
        <div className="bg-red-600 text-white text-center py-2 font-bold animate-pulse fixed top-14 left-0 right-0 z-20 text-sm">
          ⚠️ JANGAN PINDAH TAB! Pelanggaran dicatat.
        </div>
      )}

      <div className="flex-1 max-w-7xl w-full mx-auto p-3 md:p-6 flex flex-col lg:flex-row gap-4 md:gap-6 mt-2 md:mt-4">
        
        {/* Kolom Soal */}
        <div className="flex-1 min-w-0 space-y-4 md:space-y-6">
          {questions.map((q, idx) => (
            <div key={q.id} id={`soal-${idx}`} className="bg-white p-4 md:p-6 rounded-2xl shadow-sm border border-slate-200 scroll-mt-20">
              <div className="flex gap-2 md:gap-4">
                <span className="font-bold text-slate-400 text-base md:text-lg">{idx + 1}.</span>
                <div className="flex-1 overflow-hidden">
                  
                  {/* Stimulus */}
                  {q.stimulus && (
                    <div className="bg-blue-50 p-3 rounded-xl border border-blue-200 mb-4 text-sm whitespace-pre-wrap">
                      <p className="text-xs font-bold text-blue-800 mb-1">Stimulus:</p>
                      {q.stimulus}
                    </div>
                  )}
                  
                  {/* Pertanyaan */}
                  <p className="text-slate-800 text-base md:text-lg mb-3 font-medium">{q.teks}</p>
                  
                  {/* Gambar Soal */}
                  {q.gambarUrl && (
                    <img src={q.gambarUrl} alt="Gambar" className="max-h-48 rounded-lg mb-3 border object-contain" />
                  )}
                  
                  {/* Opsi Jawaban */}
                  <div className="space-y-3 mt-3">
                    {q.tipe === 'ESSAY' && (
                      <textarea
                        rows={4}
                        disabled={isSubmitting}
                        className="w-full border border-slate-300 rounded-xl p-3 text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500 disabled:bg-slate-100"
                        placeholder="Ketik jawaban..."
                        value={jawaban[q.id] || ''}
                        onChange={(e) => handleJawab(q.id, e.target.value)}
                      />
                    )}

                    {q.tipe === 'BENAR_SALAH' && (
                      <div className="border border-slate-200 rounded-xl overflow-hidden overflow-x-auto">
                        <div className="min-w-[400px]">
                          <div className="grid grid-cols-12 gap-2 bg-slate-100 p-2 text-xs font-bold text-slate-700">
                            <div className="col-span-7">Pernyataan</div>
                            <div className="col-span-2 text-center">Benar</div>
                            <div className="col-span-2 text-center">Salah</div>
                          </div>
                          <div className="divide-y divide-slate-200">
                            {q.options.map((opt) => {
                              const ans = (jawaban[q.id] || '').split(',').filter(Boolean)
                              const thisAns = ans.find((a) => a.startsWith(opt.id))
                              const isB = thisAns?.endsWith(':true')
                              const isS = thisAns?.endsWith(':false')

                              return (
                                <div key={opt.id} className="grid grid-cols-12 gap-2 p-2 items-center hover:bg-slate-50">
                                  <div className="col-span-7 text-sm">
                                    {opt.teks}
                                    {opt.gambarUrl && <img src={opt.gambarUrl} alt="P" className="mt-1 h-16 object-contain rounded border" />}
                                  </div>
                                  <div className="col-span-2 flex justify-center">
                                    <input
                                      type="radio"
                                      name={`bs-${opt.id}`}
                                      checked={!!isB}
                                      disabled={isSubmitting}
                                      onChange={() => {
                                        const o = ans.filter((a) => !a.startsWith(opt.id))
                                        handleJawab(q.id, [...o, `${opt.id}:true`].join(','))
                                      }}
                                      className="w-5 h-5 accent-emerald-600 cursor-pointer"
                                    />
                                  </div>
                                  <div className="col-span-2 flex justify-center">
                                    <input
                                      type="radio"
                                      name={`bs-${opt.id}`}
                                      checked={!!isS}
                                      disabled={isSubmitting}
                                      onChange={() => {
                                        const o = ans.filter((a) => !a.startsWith(opt.id))
                                        handleJawab(q.id, [...o, `${opt.id}:false`].join(','))
                                      }}
                                      className="w-5 h-5 accent-red-600 cursor-pointer"
                                    />
                                  </div>
                                </div>
                              )
                            })}
                          </div>
                        </div>
                      </div>
                    )}

                    {(q.tipe === 'PG' || q.tipe === 'PG_MULTI') && (
                      q.options.map((opt) => (
                        <label key={opt.id} className="flex items-start gap-2 p-2.5 rounded-xl border border-slate-200 hover:bg-slate-50 cursor-pointer">
                          <input
                            type={q.tipe === 'PG' ? 'radio' : 'checkbox'}
                            name={`q-${q.id}`}
                            value={opt.id}
                            disabled={isSubmitting}
                            checked={
                              q.tipe === 'PG_MULTI'
                                ? (jawaban[q.id] || '').split(',').includes(opt.id)
                                : jawaban[q.id] === opt.id
                            }
                            onChange={(e) => {
                              if (q.tipe === 'PG') {
                                handleJawab(q.id, opt.id)
                              } else {
                                let c = (jawaban[q.id] || '').split(',').filter(Boolean)
                                if (e.target.checked) c.push(opt.id)
                                else c = c.filter(id => id !== opt.id)
                                handleJawab(q.id, c.join(','))
                              }
                            }}
                            className="w-4 h-4 mt-0.5 accent-emerald-600 shrink-0"
                          />
                          <div className="flex-1">
                            <span className="text-sm text-slate-700">{opt.teks}</span>
                            {opt.gambarUrl && <img src={opt.gambarUrl} alt="P" className="mt-1 h-20 object-contain rounded border" />}
                          </div>
                        </label>
                      ))
                    )}
                  </div>
                </div>
              </div>
            </div>
          ))}
        </div>

        {/* Sidebar Navigasi */}
        {isSidebarOpen ? (
          <aside className="lg:w-72 w-full shrink-0">
            <div className="bg-white p-4 rounded-2xl shadow-sm border border-slate-200 lg:sticky lg:top-24">
              <div className="flex items-center justify-between border-b pb-2 mb-3">
                <h2 className="font-bold text-slate-800 flex items-center gap-2 text-sm">
                  <List size={16} className="text-emerald-600" /> Navigasi Soal
                </h2>
                <button
                  type="button"
                  onClick={() => setIsSidebarOpen(false)}
                  className="p-2 rounded-lg border border-slate-200 text-slate-500 hover:text-emerald-600"
                >
                  <ChevronRight size={20} />
                </button>
              </div>
              
              <div className="grid grid-cols-6 md:grid-cols-5 gap-1.5 mb-4">
                {questions.map((q, idx) => {
                  const isD = jawaban[q.id] !== undefined && jawaban[q.id] !== ''
                  return (
                    <button
                      key={q.id}
                      type="button"
                      onClick={() => document.getElementById(`soal-${idx}`)?.scrollIntoView({ behavior: 'smooth' })}
                      className={`w-full aspect-square flex items-center justify-center text-xs font-bold rounded-lg border transition-all ${
                        isD 
                          ? 'bg-emerald-600 text-white border-emerald-600 shadow-sm' 
                          : 'bg-slate-50 text-slate-600 border-slate-300 hover:bg-slate-200'
                      }`}
                    >
                      {idx + 1}
                    </button>
                  )
                })}
              </div>

              <button
                onClick={() => handleSelesaiUjian(false)}
                disabled={isSubmitting}
                className="w-full bg-emerald-600 hover:bg-emerald-700 text-white font-bold py-2.5 rounded-xl shadow-md transition-all flex items-center justify-center gap-2 disabled:opacity-50"
              >
                <CheckCircle size={16} /> {isSubmitting ? 'Menyimpan...' : 'Selesai Ujian'}
              </button>
            </div>
          </aside>
        ) : (
          <button
            type="button"
            onClick={() => setIsSidebarOpen(true)}
            className="fixed right-0 top-1/2 -translate-y-1/2 z-30 bg-emerald-600 hover:bg-emerald-700 text-white p-3 rounded-l-xl shadow-lg transition-colors"
          >
            <ChevronLeft size={22} />
          </button>
        )}
      </div>
    </div>
  )
}

export default function UjianPage() {
  return (
    <Suspense fallback={<div className="p-8 text-center">Memuat...</div>}>
      <UjianContent />
    </Suspense>
  )
}