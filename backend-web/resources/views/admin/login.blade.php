<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Masuk Pengurus — Info Warga</title>
<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
<style>body{font-family:'Plus Jakarta Sans',sans-serif}</style>
</head>
<body class="bg-blue-800 min-h-screen flex items-center justify-center px-4">
<form method="POST" action="{{ route('pengurus.login') }}" class="bg-white rounded-3xl shadow-xl p-8 w-full max-w-sm">
  @csrf
  <div class="text-2xl font-extrabold text-blue-800">Info Warga</div>
  <p class="text-sm text-slate-500 mt-1">Khusus Pak RT & Sekretaris RT.</p>
  @if($errors->any())
    <div class="mt-4 bg-red-50 border border-red-200 text-red-700 text-sm rounded-xl px-3 py-2">{{ $errors->first() }}</div>
  @endif
  <label class="block mt-5 text-sm font-semibold">Email</label>
  <input type="email" name="email" value="{{ old('email') }}" required class="mt-1 w-full border rounded-xl px-3 py-2" placeholder="pakrt@infowarga.test">
  <label class="block mt-4 text-sm font-semibold">Kata Sandi</label>
  <input type="password" name="password" required class="mt-1 w-full border rounded-xl px-3 py-2" placeholder="••••••••">
  <button class="mt-6 w-full bg-blue-700 hover:bg-blue-800 text-white font-bold rounded-xl py-2.5">Masuk Dashboard</button>
  <p class="mt-4 text-xs text-slate-400 text-center">Warga masuk lewat aplikasi mobile Info Warga.</p>
</form>
</body>
</html>
