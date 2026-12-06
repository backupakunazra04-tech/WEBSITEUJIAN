'use client'

import { useState, useEffect, useRef, Suspense } from 'react'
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

function UjianContent() {
  const params = useParams()
  const router = useRouter()
  const scheduleId = params.id as string

  // State Pra-Ujian
  const [token, setToken] = useState('')
  const [error, setError] = useState('')
  const [isLoading, setIsLoading] = useState(false)

  // State Countdown
  const [waktuMulai, setWaktuMulai] = useState<Date | null>(null)
  const [countdown, setCountdown] = useState('')
  const [isFetchingJadwal, setIsFetchingJadwal] = useState(true)

  // State Ujian
  const [isUjianDimulai, setIsUjianDimulai] = useState(false)
  const [isSelesai, setIsSelesai] = useState(false)
  const [isDikunci, setIsDikunci] = useState(false)
  const [pesanDikunci, setPesanDikunci] = useState('')
  const [isSubmitting, setIsSubmitting] = useState(false)

  const [participantId, setParticipantId] = useState('')
  const [questions, setQuestions] = useState<any[]>([])
  const [jawaban, setJawaban] = useState<Record<string, string>>({})
  const [sisaWaktu, setSisaWaktu] = useState(0)
  const [skorAkhir, setSkorAkhir] = useState(0)

  // State Anti-Curang & Koneksi
  const [isTabHidden, setIsTabHidden] = useState(false)
  const [isOnline, setIsOnline] = useState(true)
  // State Sidebar Navigasi
  const [isSidebarOpen, setIsSidebarOpen] = useState(true)

  // Referensi autosave
  const jawabanRef = useRef<Record<string, string>>({})
  const pendingAnswersRef = useRef<Map<string, string>>(new Map())
  const timersRef = useRef<Map<string, ReturnType<typeof setTimeout>>>(new Map())
  const inFlightRef = useRef<Map<string, Promise<boolean>>>(new Map())

  const finishInProgressRef = useRef(false)
  const visibilityWasHiddenRef = useRef(false)

  const draftKey = participantId
    ? `draft_jawaban_${scheduleId}_${participantId}`
    : ''

  // =========================================
  // UTILITAS DRAFT LOKAL
  // =========================================

  const readDraft = (key: string): Record<string, string> => {
    try {
      const raw = localStorage.getItem(key)
      if (!raw) return {}

      const parsed = JSON.parse(raw)

      if (!parsed || typeof parsed !== 'object' || Array.isArray(parsed)) {
        return {}
      }

      return parsed
    } catch {
      return {}
    }
  }

  const writeDraft = (
    key: string,
    questionId: string,
    value: string
  ) => {
    try {
      const draft = readDraft(key)
      draft[questionId] = value
      localStorage.setItem(key, JSON.stringify(draft))
    } catch (error) {
      console.error('Gagal menyimpan draft lokal:', error)
    }
  }

  const removeDraftIfUnchanged = (
    key: string,
    questionId: string,
    savedValue: string
  ) => {
    try {
      const draft = readDraft(key)

      // Jangan hapus jika sudah ada jawaban yang lebih baru
      if (draft[questionId] !== savedValue) return

      delete draft[questionId]

      if (Object.keys(draft).length === 0) {
        localStorage.removeItem(key)
      } else {
        localStorage.setItem(key, JSON.stringify(draft))
      }
    } catch (error) {
      console.error('Gagal memperbarui draft lokal:', error)
    }
  }

  // =========================================
  // AUTOSAVE SERVER
  // =========================================

  const saveAnswerNow = async (
    questionId: string
  ): Promise<boolean> => {
    if (!navigator.onLine || !participantId) {
      return false
    }

    const existingRequest = inFlightRef.current.get(questionId)

    if (existingRequest) {
      await existingRequest

      if (pendingAnswersRef.current.has(questionId)) {
        return saveAnswerNow(questionId)
      }

      return !pendingAnswersRef.current.has(questionId)
    }

    const value = pendingAnswersRef.current.get(questionId)

    if (value === undefined) {
      return true
    }

    pendingAnswersRef.current.delete(questionId)

    const currentDraftKey = draftKey

    const requestPromise = (async () => {
      try {
        const res = await fetch('/api/peserta/ujian', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
          },
          body: JSON.stringify({
            participantId,
            questionId,
            jawaban: value,
          }),
        })

        if (!res.ok) {
          throw new Error(`Autosave gagal: HTTP ${res.status}`)
        }

        if (currentDraftKey) {
          removeDraftIfUnchanged(
            currentDraftKey,
            questionId,
            value
          )
        }

        return true
      } catch (error) {
        console.error('Autosave gagal:', error)

        // Pertahankan jawaban untuk dicoba kembali.
        if (!pendingAnswersRef.current.has(questionId)) {
          pendingAnswersRef.current.set(questionId, value)
        }

        return false
      }
    })()

    inFlightRef.current.set(questionId, requestPromise)

    const success = await requestPromise

    if (inFlightRef.current.get(questionId) === requestPromise) {
      inFlightRef.current.delete(questionId)
    }

    if (success && pendingAnswersRef.current.has(questionId)) {
      return saveAnswerNow(questionId)
    }

    return success && !pendingAnswersRef.current.has(questionId)
  }

  const flushAllAnswers = async (): Promise<boolean> => {
    if (!navigator.onLine) {
      return false
    }

    timersRef.current.forEach((timer) => clearTimeout(timer))
    timersRef.current.clear()

    const activeRequests = Array.from(
      inFlightRef.current.values()
    )

    if (activeRequests.length > 0) {
      await Promise.all(activeRequests)
    }

    const questionIds = Array.from(
      pendingAnswersRef.current.keys()
    )

    const results = await Promise.all(
      questionIds.map((questionId) => saveAnswerNow(questionId))
    )

    return (
      results.every(Boolean) &&
      pendingAnswersRef.current.size === 0 &&
      inFlightRef.current.size === 0 &&
      timersRef.current.size === 0
    )
  }

  // =========================================
  // DETEKSI KONEKSI
  // =========================================

  useEffect(() => {
    setIsOnline(navigator.onLine)

    const handleOnline = () => setIsOnline(true)
    const handleOffline = () => setIsOnline(false)

    window.addEventListener('online', handleOnline)
    window.addEventListener('offline', handleOffline)

    return () => {
      window.removeEventListener('online', handleOnline)
      window.removeEventListener('offline', handleOffline)
    }
  }, [])

  // =========================================
  // AMBIL INFO JADWAL
  // =========================================

  useEffect(() => {
    let cancelled = false

    const fetchScheduleInfo = async () => {
      try {
        const res = await fetch('/api/peserta/schedules', {
          cache: 'no-store',
        })

        const data = await res.json()

        if (!res.ok) {
          throw new Error(data.error || 'Gagal mengambil jadwal')
        }

        if (!cancelled) {
          const currentSchedule = data.schedules?.find(
            (schedule: any) => schedule.id === scheduleId
          )

          if (currentSchedule) {
            setWaktuMulai(new Date(currentSchedule.waktuMulai))
          }
        }
      } catch (error) {
        console.error('Gagal mengambil info jadwal:', error)
      } finally {
        if (!cancelled) {
          setIsFetchingJadwal(false)
        }
      }
    }

    fetchScheduleInfo()

    return () => {
      cancelled = true
    }
  }, [scheduleId])

  // =========================================
  // COUNTDOWN PRA-UJIAN
  // =========================================

  useEffect(() => {
    if (!waktuMulai) return

    const updateCountdown = () => {
      const distance = waktuMulai.getTime() - Date.now()

      if (distance <= 0) {
        setCountdown('')
        return
      }

      const hours = Math.floor(distance / (1000 * 60 * 60))
      const minutes = Math.floor(
        (distance % (1000 * 60 * 60)) / (1000 * 60)
      )
      const seconds = Math.floor(
        (distance % (1000 * 60)) / 1000
      )

      setCountdown(`${hours}j ${minutes}m ${seconds}d`)
    }

    updateCountdown()

    const interval = setInterval(updateCountdown, 1000)

    return () => clearInterval(interval)
  }, [waktuMulai])

  // =========================================
  // MULAI / LANJUTKAN UJIAN
  // =========================================

  const handleMulaiUjian = async (e: React.FormEvent) => {
    e.preventDefault()

    if (isLoading) return

    setError('')
    setIsLoading(true)

    try {
      const res = await fetch('/api/peserta/mulai', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          scheduleId,
          token,
        }),
      })

      const data = await res.json()

      if (!res.ok) {
        throw new Error(
          data.error ||
          'Gagal memulai ujian. Silakan coba kembali.'
        )
      }

      const newParticipantId = data.participantId
      const newQuestions = data.questions || []

      setParticipantId(newParticipantId)
      setQuestions(newQuestions)

      const jawabanMap: Record<string, string> = {}

      if (Array.isArray(data.jawabanLama)) {
        data.jawabanLama.forEach((answer: any) => {
          jawabanMap[answer.questionId] = answer.jawaban
        })
      }

      const key = `draft_jawaban_${scheduleId}_${newParticipantId}`
      const localDraft = readDraft(key)

      const validQuestionIds = new Set(
        newQuestions.map((question: any) => question.id)
      )

      Object.entries(localDraft).forEach(([questionId, value]) => {
        if (
          validQuestionIds.has(questionId) &&
          typeof value === 'string'
        ) {
          jawabanMap[questionId] = value
          pendingAnswersRef.current.set(questionId, value)
        }
      })

      jawabanRef.current = jawabanMap
      setJawaban(jawabanMap)

      // ✅ POIN 2: Gunakan deadline dari server (bukan waktuSelesai)
      const serverDeadline = data.deadline || data.waktuSelesai
      setSisaWaktu(
        Math.max(
          0,
          new Date(serverDeadline).getTime() - Date.now()
        )
      )

      setIsUjianDimulai(true)
    } catch (err: any) {
      setError(err.message || 'Terjadi kesalahan saat memulai ujian.')
    } finally {
      setIsLoading(false)
    }
  }

  // =========================================
  // JAWAB SOAL
  // =========================================

  const handleJawab = (
    questionId: string,
    value: string
  ) => {
    if (isSelesai || isDikunci || isSubmitting) return

    const updatedAnswers = {
      ...jawabanRef.current,
      [questionId]: value,
    }

    jawabanRef.current = updatedAnswers
    setJawaban(updatedAnswers)

    if (draftKey) {
      writeDraft(draftKey, questionId, value)
    }

    pendingAnswersRef.current.set(questionId, value)

    const existingTimer = timersRef.current.get(questionId)

    if (existingTimer) {
      clearTimeout(existingTimer)
    }

    const timer = setTimeout(() => {
      timersRef.current.delete(questionId)
      void saveAnswerNow(questionId)
    }, 800)

    timersRef.current.set(questionId, timer)
  }

  // =========================================
  // SINKRONISASI SAAT ONLINE KEMBALI
  // =========================================

  useEffect(() => {
    if (!isOnline || !isUjianDimulai || isSelesai || isDikunci) {
      return
    }

    const syncDraft = async () => {
      const key = `draft_jawaban_${scheduleId}_${participantId}`
      const localDraft = readDraft(key)

      Object.entries(localDraft).forEach(([questionId, value]) => {
        if (
          typeof value === 'string' &&
          !pendingAnswersRef.current.has(questionId) &&
          jawabanRef.current[questionId] === value
        ) {
          pendingAnswersRef.current.set(questionId, value)
        }
      })

      if (pendingAnswersRef.current.size > 0) {
        await flushAllAnswers()
      }
    }

    void syncDraft()
  }, [
    isOnline,
    isUjianDimulai,
    isSelesai,
    isDikunci,
    participantId,
    scheduleId,
  ])

  // =========================================
  // SELESAIKAN UJIAN
  // =========================================

  const handleSelesaiUjian = async (isAutoSubmit = false) => {
    if (
      finishInProgressRef.current ||
      isSelesai ||
      !participantId
    ) {
      return
    }

    if (!isAutoSubmit) {
      const belumDijawab = questions.filter(
        (question) =>
          !jawabanRef.current[question.id] ||
          jawabanRef.current[question.id] === ''
      ).length

      let pesan =
        'Apakah kamu yakin ingin menyelesaikan ujian? Jawaban tidak bisa diubah lagi.'

      if (belumDijawab > 0) {
        pesan =
          `⚠️ MASIH ADA ${belumDijawab} SOAL YANG BELUM DIJAWAB!\n\n` +
          'Apakah kamu yakin ingin menyelesaikan ujian sekarang?'
      }

      if (!window.confirm(pesan)) return
    }

    finishInProgressRef.current = true
    setIsSubmitting(true)

    try {
      if (!navigator.onLine) {
        throw new Error(
          'Koneksi internet terputus. Jawaban belum dapat dikirim ke server.'
        )
      }

      const allSaved = await flushAllAnswers()

      if (!allSaved) {
        throw new Error(
          'Masih ada jawaban yang belum berhasil disimpan. Periksa koneksi internet dan coba lagi.'
        )
      }

      const res = await fetch('/api/peserta/ujian', {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          participantId,
        }),
      })

      const data = await res.json()

      if (!res.ok) {
        throw new Error(
          data.error || 'Gagal menyelesaikan ujian.'
        )
      }

      if (data.skor !== undefined) {
        setSkorAkhir(data.skor)
      }

      if (draftKey) {
        try {
          localStorage.removeItem(draftKey)
        } catch (error) {
          console.error('Gagal menghapus draft:', error)
        }
      }

      setIsSelesai(true)
    } catch (error: any) {
      alert(
        error.message ||
        'Gagal menyelesaikan ujian. Periksa koneksi internet.'
      )
    } finally {
      finishInProgressRef.current = false
      setIsSubmitting(false)
    }
  }

  // =========================================
  // TIMER UJIAN
  // =========================================

  useEffect(() => {
    if (
      !isUjianDimulai ||
      isSelesai ||
      isDikunci ||
      sisaWaktu <= 0
    ) {
      return
    }

    const timer = setInterval(() => {
      setSisaWaktu((previous) =>
        Math.max(0, previous - 1000)
      )
    }, 1000)

    return () => clearInterval(timer)
  }, [isUjianDimulai, isSelesai, isDikunci])

  // Auto-submit dijalankan satu kali ketika waktu habis.
  useEffect(() => {
    if (
      isUjianDimulai &&
      !isSelesai &&
      !isDikunci &&
      sisaWaktu <= 0
    ) {
      void handleSelesaiUjian(true)
    }
  }, [
    isUjianDimulai,
    isSelesai,
    isDikunci,
    sisaWaktu,
  ])

  // =========================================
  // POIN 1 & 4: POLLING STATUS, ANTI-CURANG & SPLIT SCREEN
  // =========================================

  useEffect(() => {
    if (
      !isUjianDimulai ||
      isSelesai ||
      isDikunci ||
      !participantId
    ) {
      return
    }

    // 1. Polling cek status ke server setiap 10 detik
    const cekStatus = setInterval(async () => {
      try {
        const res = await fetch(`/api/peserta/status?participantId=${participantId}`, {
          cache: 'no-store',
        })
        const data = await res.json()
        
        if (data.status === 'DIHENTIKAN') {
          setIsDikunci(true)
          setPesanDikunci('Ujian Anda dihentikan oleh sistem. Hubungi Proktor.')
        }
      } catch (e) {
        console.error("Gagal cek status", e)
      }
    }, 10000)

    // 2. Deteksi Pindah Tab (Visibility Change)
    const handleVisibilityChange = () => {
      if (document.hidden) {
        if (visibilityWasHiddenRef.current) return
        visibilityWasHiddenRef.current = true
        setIsTabHidden(true)

        fetch('/api/peserta/pelanggaran', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            participantId,
            scheduleId,
            tipe: 'PINDAH_TAB',
            level: 'PERINGATAN',
          }),
        }).catch((error) => console.error('Gagal mencatat peringatan:', error))
      } else {
        if (!visibilityWasHiddenRef.current) return
        visibilityWasHiddenRef.current = false
        setIsTabHidden(false)

        fetch('/api/peserta/pelanggaran', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            participantId,
            scheduleId,
            tipe: 'KEMBALI_KE_TAB',
            level: 'PELANGGARAN',
          }),
        })
          .then(async (res) => {
            const data = await res.json()
            if (!res.ok) throw new Error(data.error || 'Gagal mencatat pelanggaran')
            if (data.status === 'DIHENTIKAN') {
              setIsDikunci(true)
              setPesanDikunci(data.message || 'UJIAN ANDA DIHENTIKAN: Kamu terdeteksi melakukan kecurangan berkali-kali.')
            }
          })
          .catch((error) => console.error('Gagal mencatat pelanggaran:', error))
      }
    }

    // 3. ✅ POIN 4: Deteksi Split Screen / Layar Berubah (Blur & Resize)
    const handleBlur = () => {
      // Hanya catat sebagai peringatan untuk menghindari false positive
      // saat siswa tidak sengaja klik di luar area browser
      fetch('/api/peserta/pelanggaran', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          participantId,
          scheduleId,
          tipe: 'SPLIT_SCREEN', // Tipe ini harus ada di enum database
          level: 'PERINGATAN',
        }),
      }).catch((error) => console.error('Gagal mencatat blur:', error))
    }

    const handleResize = () => {
      // Jika ukuran layar berubah drastis (misal dari fullscreen ke split screen)
      // Catat sebagai pelanggaran
      fetch('/api/peserta/pelanggaran', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          participantId,
          scheduleId,
          tipe: 'SPLIT_SCREEN',
          level: 'PELANGGARAN',
        }),
      }).catch((error) => console.error('Gagal mencatat resize:', error))
    }

    document.addEventListener('visibilitychange', handleVisibilityChange)
    window.addEventListener('blur', handleBlur)
    window.addEventListener('resize', handleResize)

    return () => {
      clearInterval(cekStatus)
      document.removeEventListener('visibilitychange', handleVisibilityChange)
      window.removeEventListener('blur', handleBlur)
      window.removeEventListener('resize', handleResize)
    }
  }, [isUjianDimulai, isSelesai, isDikunci, participantId, scheduleId])

  // =========================================
  // BLOKIR COPY-PASTE
  // =========================================

  useEffect(() => {
    if (!isUjianDimulai || isSelesai || isDikunci) {
      return
    }

    const preventCopyPaste = (event: Event) => {
      event.preventDefault()
      alert('Dilarang menyalin atau menempel pada halaman ujian!')
    }

    document.addEventListener('copy', preventCopyPaste)
    document.addEventListener('paste', preventCopyPaste)

    return () => {
      document.removeEventListener('copy', preventCopyPaste)
      document.removeEventListener('paste', preventCopyPaste)
    }
  }, [isUjianDimulai, isSelesai, isDikunci])

  // =========================================
  // BERSIHKAN TIMER AUTOSAVE
  // =========================================

  useEffect(() => {
    return () => {
      timersRef.current.forEach((timer) => clearTimeout(timer))
      timersRef.current.clear()
    }
  }, [])

  // =========================================
  // FORMAT WAKTU
  // =========================================

  const formatWaktu = (ms: number) => {
    const totalDetik = Math.floor(ms / 1000)
    const jam = Math.floor(totalDetik / 3600)
    const menit = Math.floor((totalDetik % 3600) / 60)
    const detik = totalDetik % 60

    return (
      `${jam.toString().padStart(2, '0')}:` +
      `${menit.toString().padStart(2, '0')}:` +
      `${detik.toString().padStart(2, '0')}`
    )
  }

  // =========================================
  // RENDER DIKUNCI
  // =========================================

  if (isDikunci) {
    return (
      <div className="min-h-screen bg-red-50 flex items-center justify-center p-4">
        <div className="bg-white p-6 md:p-8 rounded-3xl shadow-xl w-full max-w-md border border-red-200 text-center">
          <div className="w-16 h-16 md:w-20 md:h-20 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4 md:mb-6">
            <ShieldAlert size={32} className="text-red-600 md:w-10 md:h-10" />
          </div>

          <h1 className="text-xl md:text-2xl font-bold text-red-600 mb-2">
            Ujian Dihentikan
          </h1>

          <p className="text-slate-600 text-sm mb-6">
            {pesanDikunci}
          </p>

          <p className="text-xs md:text-sm text-slate-500 mb-6">
            Hubungi Proktor untuk di-reset ulang.
          </p>

          <button
            onClick={() => window.location.href = '/login'}
            className="w-full bg-red-600 hover:bg-red-700 text-white font-bold py-3 rounded-xl shadow-lg transition-all"
          >
            Kembali ke Login
          </button>
        </div>
      </div>
    )
  }

  // =========================================
  // RENDER SELESAI
  // =========================================

  if (isSelesai) {
    return (
      <div className="min-h-screen bg-slate-50 flex items-center justify-center p-4">
        <div className="bg-white p-6 md:p-8 rounded-3xl shadow-xl w-full max-w-md border border-slate-200 text-center">
          <div className="w-16 h-16 md:w-20 md:h-20 bg-emerald-100 rounded-full flex items-center justify-center mx-auto mb-4 md:mb-6">
            <CheckCircle size={32} className="text-emerald-600 md:w-10 md:h-10" />
          </div>

          <h1 className="text-xl md:text-2xl font-bold text-slate-800 mb-2">
            Ujian Selesai!
          </h1>

          <p className="text-slate-500 text-sm mb-6">
            Jawabanmu sudah tersimpan di sistem.
          </p>

          <div className="bg-emerald-50 border border-emerald-200 rounded-2xl p-4 md:p-6 mb-6 md:mb-8">
            <p className="text-sm font-medium text-emerald-800 mb-1">
              Skor Sementara (PG & B/S):
            </p>

            <p className="text-3xl md:text-4xl font-black text-emerald-600">
              {skorAkhir}
            </p>

            <p className="text-xs text-emerald-600/70 mt-2">
              *Nilai essay akan ditambahkan setelah dikoreksi guru.
            </p>
          </div>

          <button
            onClick={() => router.push('/login')}
            className="w-full bg-emerald-600 hover:bg-emerald-700 text-white font-bold py-3 rounded-xl shadow-lg transition-all"
          >
            Keluar
          </button>
        </div>
      </div>
    )
  }

  // =========================================
  // RENDER PRA-UJIAN
  // =========================================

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

          <h1 className="text-xl md:text-2xl font-bold text-center text-slate-800 mb-2">
            Konfirmasi Ujian
          </h1>

          <p className="text-center text-slate-500 text-sm mb-6 md:mb-8">
            Masukkan token dari proktor untuk memulai.
          </p>

          {countdown && (
            <div className="bg-amber-50 border border-amber-200 p-3 md:p-4 rounded-xl text-center mb-6">
              <p className="text-amber-800 font-medium text-sm mb-1">
                Ujian belum dimulai. Tunggu sebentar lagi:
              </p>

              <p className="text-2xl md:text-3xl font-mono font-bold text-amber-600">
                {countdown}
              </p>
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
                <label className="block text-sm font-medium text-slate-700 mb-1">
                  Token Ujian
                </label>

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

  // =========================================
  // RENDER UJIAN
  // =========================================

  return (
    <div className="min-h-screen bg-slate-100 flex flex-col">
      {!isOnline && (
        <div className="bg-amber-500 text-white text-center py-2 font-bold animate-pulse flex items-center justify-center gap-2 text-sm md:text-base">
          <WifiOff size={18} />
          Koneksi Internet Terputus! Jawaban disimpan sementara di perangkat ini.
        </div>
      )}

      {/* HEADER */}
      <header className="bg-white border-b border-slate-200 px-4 md:px-6 py-3 md:py-4 flex justify-between items-center sticky top-0 z-10 shadow-sm">
        <h1 className="font-bold text-sm md:text-lg text-slate-800">
          Ujian Online
        </h1>

        <div className="flex items-center gap-2 md:gap-4">
          <div
            className={`flex items-center gap-1 md:gap-2 px-2 md:px-4 py-1.5 md:py-2 rounded-lg font-mono font-bold border text-sm md:text-base ${
              sisaWaktu < 300000
                ? 'bg-red-50 text-red-700 border-red-200 animate-pulse'
                : 'bg-emerald-50 text-emerald-700 border-emerald-200'
            }`}
          >
            <Clock size={14} className="md:w-4 md:h-4" />
            {formatWaktu(sisaWaktu)}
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
        <div className="bg-red-600 text-white text-center py-2 font-bold animate-pulse fixed top-14 left-0 right-0 z-20 text-sm md:text-base">
          ⚠️ JANGAN PINDAH TAB! Pelanggaran sedang dicatat.
        </div>
      )}

      
        {/* LAYOUT UJIAN */}
        <div className="flex-1 max-w-7xl w-full mx-auto p-3 md:p-6 flex flex-col lg:flex-row gap-4 md:gap-6 mt-2 md:mt-4">

          {/* KOLOM SOAL */}
          <div className="flex-1 min-w-0 space-y-4 md:space-y-6">
            {questions.length === 0 ? (
              <div className="bg-white p-8 md:p-12 rounded-2xl shadow-sm border border-slate-200 text-center text-slate-500">
                <ShieldAlert size={40} className="mx-auto text-amber-400 mb-4" />
                <h2 className="text-lg font-bold text-slate-800 mb-2">
                  Soal Tidak Ditemukan
                </h2>
                <p>Guru belum memasukkan soal untuk ujian ini.</p>
              </div>
            ) : (
              questions.map((q, idx) => (
                <div
                  key={q.id}
                  id={`soal-${idx}`}
                  className="bg-white p-4 md:p-6 rounded-2xl shadow-sm border border-slate-200 scroll-mt-20 md:scroll-mt-24"
                >
                  <div className="flex gap-2 md:gap-4">
                    <span className="font-bold text-slate-400 text-base md:text-lg">
                      {idx + 1}.
                    </span>

                    <div className="flex-1 overflow-hidden">
                      {q.stimulus && (
                        <div className="bg-blue-50 p-3 md:p-4 rounded-xl border border-blue-200 mb-4 text-slate-800 text-sm md:text-base whitespace-pre-wrap">
                          <p className="text-xs font-bold text-blue-800 mb-2">
                            Stimulus / Teks Bacaan:
                          </p>
                          {q.stimulus}
                        </div>
                      )}

                      <p className="text-slate-800 text-base md:text-lg mb-3 md:mb-4 font-medium">
                        {q.teks}
                      </p>

                      {q.gambarUrl && (
                        <img
                          src={q.gambarUrl}
                          alt="Gambar Soal"
                          className="max-h-48 md:max-h-64 rounded-lg mb-3 md:mb-4 border object-contain"
                        />
                      )}

                      <div className="space-y-3 mt-3 md:mt-4">
                        {q.tipe === 'ESSAY' ? (
                          <textarea
                            rows={4}
                            disabled={isSubmitting}
                            className="w-full border border-slate-300 rounded-xl p-3 text-slate-700 focus:outline-none focus:ring-2 focus:ring-emerald-500 text-sm md:text-base disabled:bg-slate-100"
                            placeholder="Ketik jawaban essay kamu di sini..."
                            value={jawaban[q.id] || ''}
                            onChange={(e) => handleJawab(q.id, e.target.value)}
                          />
                        ) : q.tipe === 'BENAR_SALAH' ? (
                          <div className="border border-slate-200 rounded-xl overflow-hidden overflow-x-auto">
                            <div className="min-w-[400px]">
                              <div className="grid grid-cols-12 gap-2 bg-slate-100 p-2 md:p-3 text-xs md:text-sm font-bold text-slate-700">
                                <div className="col-span-7 md:col-span-8">
                                  Pernyataan
                                </div>
                                <div className="col-span-2 text-center">Benar</div>
                                <div className="col-span-2 text-center">Salah</div>
                              </div>

                              <div className="divide-y divide-slate-200">
                                {q.options.map((opt: any) => {
                                  const currentAnswers = (
                                    jawaban[q.id] || ''
                                  ).split(',').filter(Boolean)

                                  const thisAnswer = currentAnswers.find(
                                    (answer: string) =>
                                      answer.startsWith(`${opt.id}:`)
                                  )

                                  const isBenar = thisAnswer?.endsWith(':true')
                                  const isSalah = thisAnswer?.endsWith(':false')

                                  return (
                                    <div
                                      key={opt.id}
                                      className="grid grid-cols-12 gap-2 p-2 md:p-3 items-center hover:bg-slate-50"
                                    >
                                      <div className="col-span-7 md:col-span-8 text-sm md:text-base text-slate-800">
                                        {opt.teks}
                                        {opt.gambarUrl && (
                                          <img
                                            src={opt.gambarUrl}
                                            alt="Gambar Pernyataan"
                                            className="mt-1 md:mt-2 h-16 md:h-24 object-contain rounded border"
                                          />
                                        )}
                                      </div>

                                      <div className="col-span-2 flex justify-center">
                                        <input
                                          type="radio"
                                          name={`bs-${opt.id}`}
                                          checked={!!isBenar}
                                          disabled={isSubmitting}
                                          onChange={() => {
                                            const others = currentAnswers.filter(
                                              (answer: string) =>
                                                !answer.startsWith(`${opt.id}:`)
                                            )
                                            handleJawab(
                                              q.id,
                                              [...others, `${opt.id}:true`].join(',')
                                            )
                                          }}
                                          className="w-5 h-5 md:w-6 md:h-6 accent-emerald-600 cursor-pointer"
                                        />
                                      </div>

                                      <div className="col-span-2 flex justify-center">
                                        <input
                                          type="radio"
                                          name={`bs-${opt.id}`}
                                          checked={!!isSalah}
                                          disabled={isSubmitting}
                                          onChange={() => {
                                            const others = currentAnswers.filter(
                                              (answer: string) =>
                                                !answer.startsWith(`${opt.id}:`)
                                            )
                                            handleJawab(
                                              q.id,
                                              [...others, `${opt.id}:false`].join(',')
                                            )
                                          }}
                                          className="w-5 h-5 md:w-6 md:h-6 accent-red-600 cursor-pointer"
                                        />
                                      </div>
                                    </div>
                                  )
                                })}
                              </div>
                            </div>
                          </div>
                        ) : (
                          q.options.map((opt: any) => (
                            <label
                              key={opt.id}
                              className="flex items-start gap-2 md:gap-3 p-2.5 md:p-3 rounded-xl border border-slate-200 hover:bg-slate-50 cursor-pointer transition-colors"
                            >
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
                                    let current = (
                                      jawaban[q.id] || ''
                                    ).split(',').filter(Boolean)

                                    if (e.target.checked) {
                                      current.push(opt.id)
                                    } else {
                                      current = current.filter(
                                        (id) => id !== opt.id
                                      )
                                    }

                                    handleJawab(q.id, current.join(','))
                                  }
                                }}
                                className="w-4 h-4 md:w-5 md:h-5 mt-0.5 md:mt-1 accent-emerald-600 shrink-0"
                              />

                              <div className="flex-1">
                                <span className="text-sm md:text-base text-slate-700">
                                  {opt.teks}
                                </span>

                                {opt.gambarUrl && (
                                  <img
                                    src={opt.gambarUrl}
                                    alt="Gambar Pilihan"
                                    className="mt-1 md:mt-2 h-20 md:h-32 object-contain rounded border"
                                  />
                                )}
                              </div>
                            </label>
                          ))
                        )}
                      </div>
                    </div>
                  </div>
                </div>
              ))
            )}
          </div>

          {/* SIDEBAR NAVIGASI */}
          {isSidebarOpen ? (
            <aside className="lg:w-72 w-full shrink-0">
              <div className="bg-white p-4 md:p-5 rounded-2xl shadow-sm border border-slate-200 lg:sticky lg:top-24">

                <div className="flex items-center justify-between border-b pb-2 mb-3 md:mb-4">
                  <h2 className="font-bold text-slate-800 flex items-center gap-2 text-sm md:text-base">
                    <List size={16} className="text-emerald-600 md:w-5 md:h-5" />
                    Navigasi Soal
                  </h2>

                  <button
                    type="button"
                    onClick={() => setIsSidebarOpen(false)}
                    className="p-2 rounded-lg border border-slate-200 text-slate-500 hover:text-emerald-600 hover:bg-emerald-50 transition-colors"
                    title="Tutup navigasi soal"
                    aria-label="Tutup navigasi soal"
                  >
                    <ChevronRight size={20} />
                  </button>
                </div>

                <div className="grid grid-cols-6 md:grid-cols-5 gap-1.5 md:gap-2 mb-4 md:mb-6">
                  {questions.map((q, idx) => {
                    const isDijawab =
                      jawaban[q.id] !== undefined &&
                      jawaban[q.id] !== ''

                    return (
                      <button
                        key={q.id}
                        type="button"
                        onClick={() =>
                          document
                            .getElementById(`soal-${idx}`)
                            ?.scrollIntoView({ behavior: 'smooth' })
                        }
                        className={`w-full aspect-square flex items-center justify-center text-xs md:text-sm font-bold rounded-lg border transition-all ${
                          isDijawab
                            ? 'bg-emerald-600 text-white border-emerald-600 shadow-sm'
                            : 'bg-slate-50 text-slate-600 border-slate-300 hover:bg-slate-200'
                        }`}
                      >
                        {idx + 1}
                      </button>
                    )
                  })}
                </div>

                <div className="flex lg:flex-col gap-2 text-xs text-slate-500 mb-4 md:mb-6 border-t pt-3 md:pt-4">
                  <div className="flex items-center gap-2">
                    <div className="w-3 h-3 md:w-4 md:h-4 rounded bg-emerald-600 border border-emerald-600" />
                    <span>Sudah Dijawab</span>
                  </div>

                  <div className="flex items-center gap-2">
                    <div className="w-3 h-3 md:w-4 md:h-4 rounded bg-slate-50 border border-slate-300" />
                    <span>Belum Dijawab</span>
                  </div>
                </div>

                <button
                  onClick={() => handleSelesaiUjian(false)}
                  disabled={isSubmitting}
                  className="w-full bg-emerald-600 hover:bg-emerald-700 text-white font-bold py-2.5 md:py-3 text-sm md:text-base rounded-xl shadow-md transition-all flex items-center justify-center gap-2 disabled:opacity-50"
                >
                  <CheckCircle size={16} className="md:w-5 md:h-5" />
                  {isSubmitting ? 'Menyimpan Jawaban...' : 'Selesai Ujian'}
                </button>
              </div>
            </aside>
          ) : (
            <button
              type="button"
              onClick={() => setIsSidebarOpen(true)}
              className="fixed right-0 top-1/2 -translate-y-1/2 z-30 bg-emerald-600 hover:bg-emerald-700 text-white p-3 rounded-l-xl shadow-lg transition-colors"
              title="Buka navigasi soal"
              aria-label="Buka navigasi soal"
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
    <Suspense
      fallback={
        <div className="p-8 text-center">
          Memuat...
        </div>
      }
    >
      <UjianContent />
    </Suspense>
  )
}