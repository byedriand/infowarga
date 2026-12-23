<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{{ $judul }} — Info Warga</title>
<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<style>body{font-family:'Plus Jakarta Sans',system-ui,sans-serif}</style>
</head>
<body class="min-h-screen flex items-center justify-center p-4 sm:p-6" style="background:radial-gradient(900px 520px at 88% -10%,rgba(14,165,233,.55) 0%,transparent 55%),radial-gradient(820px 500px at -12% 112%,rgba(79,70,229,.5) 0%,transparent 55%),linear-gradient(150deg,#0B1E4B,#172554 45%,#1E40AF 82%,#2563EB)">
<div class="w-full max-w-[520px]">
  <div class="bg-white rounded-[26px] overflow-hidden shadow-[0_34px_80px_rgba(2,12,40,.5)] ring-1 ring-white/40">
    <div class="relative px-8 sm:px-10 py-8" style="background:radial-gradient(420px 220px at 94% -40%,rgba(125,211,252,.7) 0%,transparent 60%),linear-gradient(120deg,#13265C,#1E40AF 62%,#0369A1)">
      <div class="flex items-start justify-between gap-4">
        <div>
          <p class="text-[10.5px] font-extrabold tracking-[0.24em] uppercase text-sky-300">Aplikasi Resmi Lingkungan RT</p>
          <p class="mt-2 text-[28px] leading-none font-extrabold tracking-tight text-white">Info Warga</p>
          <p class="mt-2 text-[13px] font-semibold text-sky-200">Inspirasi, Aspirasi, Harmoni.</p>
        </div>
        <span class="shrink-0 rounded-full border border-white/40 bg-white/10 px-3 py-1.5 text-[11px] font-bold text-sky-100">RT 005 / RW 012</span>
      </div>
    </div>
    <div class="px-8 sm:px-10 pt-9 pb-10">
      @if(empty($formReset))
      <div class="flex items-center gap-4">
        @if(($status ?? 'berhasil') === 'gagal')
        <div class="grid h-16 w-16 shrink-0 place-items-center rounded-2xl bg-gradient-to-br from-amber-400 to-amber-600 shadow-lg shadow-amber-500/35 ring-4 ring-amber-100">
          <svg width="30" height="30" viewBox="0 0 24 24" fill="none"><path d="M12 5v9" stroke="#fff" stroke-width="3" stroke-linecap="round"/><circle cx="12" cy="18" r="1.8" fill="#fff"/></svg>
        </div>
        <div>
          <span class="inline-block rounded-full bg-amber-50 border border-amber-200 px-3 py-1 text-[11px] font-extrabold tracking-[0.12em] uppercase text-amber-700">Perlu Tindakan</span>
          <h1 class="mt-2 text-[26px] leading-tight font-extrabold tracking-tight text-slate-900">{{ $judul }}</h1>
        </div>
        @else
        <div class="grid h-16 w-16 shrink-0 place-items-center rounded-2xl bg-gradient-to-br from-emerald-400 to-emerald-600 shadow-lg shadow-emerald-500/35 ring-4 ring-emerald-100">
          <svg width="32" height="32" viewBox="0 0 24 24" fill="none"><path d="M4.5 12.5l5 5L19.5 7" stroke="#fff" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/></svg>
        </div>
        <div>
          <span class="inline-block rounded-full bg-emerald-50 border border-emerald-200 px-3 py-1 text-[11px] font-extrabold tracking-[0.12em] uppercase text-emerald-700">Berhasil</span>
          <h1 class="mt-2 text-[26px] leading-tight font-extrabold tracking-tight text-slate-900">{{ $judul }}</h1>
        </div>
        @endif
      </div>
      <p class="mt-5 text-[15px] leading-relaxed text-slate-500 font-medium">{{ $pesan }}</p>
      <div class="mt-7 grid grid-cols-3 gap-3 text-center">
        <div class="rounded-2xl bg-slate-50 border border-slate-100 px-2 py-4">
          <div class="mx-auto grid h-9 w-9 place-items-center rounded-xl bg-blue-700 text-white text-sm font-extrabold">1</div>
          <p class="mt-2 text-[11.5px] font-bold text-slate-600 leading-snug">Buka aplikasi Info Warga</p>
        </div>
        <div class="rounded-2xl bg-slate-50 border border-slate-100 px-2 py-4">
          <div class="mx-auto grid h-9 w-9 place-items-center rounded-xl bg-blue-700 text-white text-sm font-extrabold">2</div>
          <p class="mt-2 text-[11.5px] font-bold text-slate-600 leading-snug">Masuk dengan Gmail kamu</p>
        </div>
        <div class="rounded-2xl bg-slate-50 border border-slate-100 px-2 py-4">
          <div class="mx-auto grid h-9 w-9 place-items-center rounded-xl bg-blue-700 text-white text-sm font-extrabold">3</div>
          <p class="mt-2 text-[11.5px] font-bold text-slate-600 leading-snug">Tunggu verifikasi Pak RT</p>
        </div>
      </div>
      @else
      <span class="inline-block rounded-full bg-blue-50 border border-blue-200 px-3 py-1 text-[11px] font-extrabold tracking-[0.12em] uppercase text-blue-700">Keamanan Akun</span>
      <h1 class="mt-3 text-[26px] leading-tight font-extrabold tracking-tight text-slate-900">{{ $judul }}</h1>
      <p class="mt-3 text-[15px] leading-relaxed text-slate-500 font-medium">{{ $pesan }}</p>
      <form method="POST" action="{{ url('/reset-sandi') }}" class="mt-7 space-y-5">
        @csrf
        <input type="hidden" name="email" value="{{ $email }}">
        <input type="hidden" name="token" value="{{ $token }}">
        <div>
          <label class="text-[13px] font-bold text-slate-700">Kata Sandi Baru</label>
          <input name="password" type="password" required minlength="8" placeholder="Minimal 8 karakter" class="mt-2 w-full rounded-2xl border border-slate-200 bg-slate-50/70 px-4 py-3.5 text-[15px] font-medium outline-none focus:border-blue-500 focus:ring-4 focus:ring-blue-100 transition">
        </div>
        <div>
          <label class="text-[13px] font-bold text-slate-700">Ulangi Kata Sandi Baru</label>
          <input name="password_confirmation" type="password" required minlength="8" placeholder="Ketik ulang kata sandi baru" class="mt-2 w-full rounded-2xl border border-slate-200 bg-slate-50/70 px-4 py-3.5 text-[15px] font-medium outline-none focus:border-blue-500 focus:ring-4 focus:ring-blue-100 transition">
        </div>
        @error('password')<p class="rounded-2xl bg-red-50 border border-red-200 px-4 py-3 text-sm font-bold text-red-600">{{ $message }}</p>@enderror
        <button class="w-full rounded-2xl bg-gradient-to-r from-blue-900 via-blue-700 to-sky-500 px-6 py-4 text-[15.5px] font-extrabold text-white shadow-lg shadow-blue-600/30 hover:brightness-110 active:scale-[0.99] transition">Simpan Kata Sandi Baru</button>
        <p class="text-center text-xs font-medium text-slate-400">Setelah tersimpan, masuk kembali lewat aplikasi Info Warga.</p>
      </form>
      @endif
      <div class="mt-9 border-t border-slate-100 pt-5 flex items-center justify-between gap-4">
        <p class="text-xs font-semibold text-slate-400">Tim Info Warga</p>
        <p class="text-xs font-bold text-blue-700">Inspirasi, Aspirasi, Harmoni.</p>
      </div>
    </div>
  </div>
  <p class="mt-5 text-center text-xs font-semibold text-sky-200/90">Jl. Pluto Utara &middot; RT 005 / RW 012</p>
</div>
</body>
</html>
