<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{{ $judul }} — Info Warga</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-gradient-to-br from-blue-950 via-blue-800 to-blue-600 flex items-center justify-center p-4">
<div class="w-full max-w-md bg-white rounded-3xl shadow-2xl p-8">
  <p class="text-[11px] font-extrabold tracking-[0.14em] uppercase text-blue-700">Info Warga</p>
  <h1 class="mt-2 text-2xl font-extrabold text-slate-900">{{ $judul }}</h1>
  <p class="mt-2 text-sm text-slate-500 font-medium leading-relaxed">{{ $pesan }}</p>
  @if(!empty($formReset))
  <form method="POST" action="{{ url('/reset-sandi') }}" class="mt-5 space-y-4">
    @csrf
    <input type="hidden" name="email" value="{{ $email }}">
    <input type="hidden" name="token" value="{{ $token }}">
    <div>
      <label class="text-xs font-bold text-slate-600">Kata Sandi Baru (min. 8 karakter)</label>
      <input name="password" type="password" required minlength="8" class="mt-1.5 w-full border border-slate-200 rounded-2xl px-4 py-3 bg-slate-50/60">
    </div>
    <div>
      <label class="text-xs font-bold text-slate-600">Ulangi Kata Sandi Baru</label>
      <input name="password_confirmation" type="password" required minlength="8" class="mt-1.5 w-full border border-slate-200 rounded-2xl px-4 py-3 bg-slate-50/60">
    </div>
    @error('password')<p class="text-sm font-bold text-red-600">{{ $message }}</p>@enderror
    <button class="w-full bg-gradient-to-r from-blue-800 via-blue-700 to-sky-500 text-white font-bold rounded-2xl px-6 py-3.5 shadow-lg shadow-blue-600/30">Simpan Kata Sandi Baru</button>
  </form>
  @endif
  <p class="mt-6 text-xs text-slate-400 font-medium">Inspirasi, Aspirasi, Harmoni.</p>
</div>
</body>
</html>
