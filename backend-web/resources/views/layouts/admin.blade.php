<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>@yield('judul', 'Dashboard') — Info Warga Pengurus</title>
<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&display=swap" rel="stylesheet">
<style>body{font-family:'Plus Jakarta Sans',sans-serif}</style>
</head>
<body class="bg-slate-100 text-slate-800">
<div class="flex min-h-screen">
  <aside class="w-64 bg-blue-800 text-white flex flex-col">
    <div class="p-5">
      <div class="text-xl font-extrabold">Info Warga</div>
      <div class="text-blue-200 text-sm">Dashboard Pengurus RT</div>
      <div class="mt-3 text-xs bg-blue-900 rounded-lg px-3 py-2">
        {{ auth()->user()->nama }}<br>
        <span class="text-blue-300">{{ auth()->user()->peran === 'pak_rt' ? 'Pak RT (Admin Utama)' : 'Sekretaris RT' }}</span><br>
        <span class="text-blue-300">{{ auth()->user()->rt->label() }}</span>
      </div>
    </div>
    <nav class="flex-1 px-3 space-y-1 text-sm">
      <a href="{{ route('admin.dashboard') }}" class="block px-3 py-2 rounded-lg hover:bg-blue-700">Dashboard</a>
      <a href="{{ route('admin.pengumuman.index') }}" class="block px-3 py-2 rounded-lg hover:bg-blue-700">Pengumuman</a>
      <a href="{{ route('admin.berita.index') }}" class="block px-3 py-2 rounded-lg hover:bg-blue-700">Berita Penting</a>
      <a href="{{ route('admin.aspirasi.index') }}" class="block px-3 py-2 rounded-lg hover:bg-blue-700">Aspirasi Warga @if(!auth()->user()->isPakRt())<span class="text-blue-300">(terkunci)</span>@endif</a>
      <a href="{{ route('admin.warga.index') }}" class="block px-3 py-2 rounded-lg hover:bg-blue-700">Data Warga</a>
    </nav>
    <form method="POST" action="{{ route('pengurus.logout') }}" class="p-4">
      @csrf
      <button class="w-full bg-blue-900 hover:bg-blue-950 rounded-lg py-2 text-sm">Keluar</button>
    </form>
  </aside>
  <main class="flex-1 p-6">
    @if(session('sukses'))
      <div class="mb-4 bg-green-100 border border-green-300 text-green-800 rounded-lg px-4 py-3 text-sm">{{ session('sukses') }}</div>
    @endif
    @yield('konten')
  </main>
</div>
</body>
</html>
