<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>@yield('judul', 'Dashboard') — Info Warga Pengurus</title>
<script src="https://cdn.tailwindcss.com"></script>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<style>
  body{font-family:'Plus Jakarta Sans',sans-serif}
  .sisi{background:linear-gradient(180deg,#081C56 0%,#0F2F86 52%,#1D4ED8 135%)}
  .kepala{background:linear-gradient(90deg,#081C56 0%,#0F2F86 58%,#1D4ED8 165%)}
  .kisi{background-image:linear-gradient(rgba(255,255,255,.05) 1px,transparent 1px),linear-gradient(90deg,rgba(255,255,255,.05) 1px,transparent 1px);background-size:44px 44px}
  .kaca{background:rgba(255,255,255,.09);border:1px solid rgba(255,255,255,.16);backdrop-filter:blur(8px)}
  .menu{display:flex;align-items:center;gap:.7rem;padding:.65rem .8rem;border-radius:.9rem;font-weight:600;color:#DBEAFE;transition:all .25s}
  .menu:hover{background:rgba(255,255,255,.12);color:#fff;transform:translateX(3px)}
  .menu-aktif{background:#fff;color:#1E3A8A;box-shadow:0 12px 24px -10px rgba(0,0,0,.45)}
  .menu-aktif:hover{background:#fff;color:#1E3A8A;transform:none}
  .kartu{background:#fff;border:1px solid rgba(203,213,225,.75);border-radius:1.4rem;box-shadow:0 18px 36px -22px rgba(15,45,110,.22)}
  @keyframes muncul{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
  .muncul{animation:muncul .7s cubic-bezier(.22,.8,.32,1) both}
  @keyframes toastMasuk{from{opacity:0;transform:translateX(24px)}to{opacity:1;transform:translateX(0)}}
  .toast-masuk{animation:toastMasuk .45s cubic-bezier(.22,.8,.32,1) both}
  .toast-hilang{opacity:0;transform:translateX(24px);transition:all .4s ease}
  @keyframes modalMasuk{from{opacity:0;transform:translateY(14px) scale(.97)}to{opacity:1;transform:translateY(0) scale(1)}}
  .modal-masuk{animation:modalMasuk .3s cubic-bezier(.22,.8,.32,1) both}
  @keyframes barJalan{from{width:100%}to{width:0%}}
  .bar-jalan{animation:barJalan 4.6s linear both}
  ::-webkit-scrollbar{width:10px;height:10px}
  ::-webkit-scrollbar-thumb{background:#B9C8E4;border-radius:8px;border:2px solid #EDF2FA}
  ::-webkit-scrollbar-track{background:transparent}
</style>
</head>
<body class="bg-[#EDF2FA] text-slate-800 antialiased">
@php($logo = 'data:image/webp;base64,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')
<div class="flex min-h-screen">
  {{-- ============ SIDEBAR ============ --}}
  <aside class="sisi relative w-72 shrink-0 text-white hidden md:flex flex-col overflow-hidden">
    <div class="kisi absolute inset-0 pointer-events-none"></div>
    <div class="absolute -top-24 -right-24 w-72 h-72 rounded-full bg-sky-400/25 blur-3xl pointer-events-none"></div>
    <div class="absolute bottom-0 -left-28 w-72 h-72 rounded-full bg-blue-300/15 blur-3xl pointer-events-none"></div>

    <div class="relative p-6 pb-2">
      <a href="{{ route('admin.dashboard') }}" class="flex items-center gap-3">
        <span class="bg-white rounded-2xl p-1.5 shadow-lg shadow-blue-950/30 shrink-0">
          <img src="{{ $logo }}" alt="Logo Info Warga" class="w-10 h-10 rounded-xl">
        </span>
        <span>
          <span class="block text-lg font-extrabold leading-tight tracking-tight">Info Warga</span>
          <span class="block text-[11px] font-semibold text-blue-200 tracking-wide uppercase">Dashboard Pengurus RT</span>
        </span>
      </a>

      <a href="{{ route('admin.profil.edit') }}" class="relative block mt-6 rounded-3xl p-px bg-gradient-to-br from-sky-300/60 via-white/15 to-white/5 transition-all duration-300 hover:from-sky-300/90 hover:via-white/25 group">
        <span class="block rounded-[23px] bg-blue-950/45 backdrop-blur px-4 py-4">
          <span class="flex items-center gap-3.5">
            <span class="relative shrink-0">
              @if(auth()->user()->foto_url)
              <img src="{{ auth()->user()->foto_url }}" alt="Foto {{ auth()->user()->nama }}" class="w-12 h-12 rounded-2xl object-cover ring-2 ring-sky-300/60 shadow-lg shadow-blue-950/40">
              @else
              <span class="w-12 h-12 rounded-2xl bg-gradient-to-br from-sky-400 to-blue-700 flex items-center justify-center font-extrabold text-xl text-white shadow-lg shadow-blue-950/40 ring-2 ring-sky-300/50">{{ strtoupper(substr(auth()->user()->nama, 0, 1)) }}</span>
              @endif
              <span class="absolute -bottom-1 -right-1 w-3.5 h-3.5 rounded-full bg-emerald-400 ring-[2.5px] ring-blue-950/70" title="Sedang aktif"></span>
            </span>
            <span class="min-w-0">
              <span class="block font-extrabold text-[15px] leading-tight truncate">{{ auth()->user()->nama }}</span>
              <span class="inline-flex items-center gap-1 mt-1.5 text-[10px] font-bold whitespace-nowrap bg-sky-400/20 border border-sky-200/30 text-sky-100 rounded-full px-2 py-0.5">
                <svg class="w-3 h-3" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75m-3-7.036A11.959 11.959 0 013.598 6 11.99 11.99 0 003 9.749c0 5.592 3.824 10.29 9 11.623 5.176-1.332 9-6.03 9-11.622 0-1.31-.21-2.571-.598-3.751h-.152c-3.196 0-6.1-1.248-8.25-3.285z"/></svg>
                {{ auth()->user()->peran === 'pak_rt' ? 'Pak RT — Admin Utama' : 'Pengurus RT' }}
              </span>
            </span>
          </span>
          <span class="flex items-center gap-1.5 mt-3.5 text-[11px] text-blue-200 font-medium">
            <svg class="w-3.5 h-3.5 shrink-0 text-sky-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15 10.5a3 3 0 11-6 0 3 3 0 016 0z"/><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 10.5c0 7.142-7.5 11.25-7.5 11.25S4.5 17.642 4.5 10.5a7.5 7.5 0 1115 0z"/></svg>
            {{ auth()->user()->rt->label() }}
          </span>
          <span class="flex items-center gap-2 border-t border-white/10 mt-3 pt-3 text-xs font-bold text-sky-300 group-hover:text-white transition-colors">
            <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.862 3.487a2.25 2.25 0 113.182 3.182L7.5 19.213 3 21l1.787-4.5L16.862 3.487z"/></svg>
            Ubah Profil
            <svg class="w-3.5 h-3.5 ml-auto transition-transform duration-300 group-hover:translate-x-1" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M8.25 4.5l7.5 7.5-7.5 7.5"/></svg>
          </span>
        </span>
      </a>
    </div>

    <nav class="relative flex-1 px-4 py-5 space-y-1.5 text-sm">
      <div class="px-2 pb-1 text-[10px] font-extrabold tracking-[0.18em] text-blue-300/80 uppercase">Menu Utama</div>
      <a href="{{ route('admin.dashboard') }}" class="menu {{ request()->routeIs('admin.dashboard') ? 'menu-aktif' : '' }}">
        <svg class="w-5 h-5 shrink-0" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3.75 6A2.25 2.25 0 016 3.75h2.25A2.25 2.25 0 0110.5 6v2.25a2.25 2.25 0 01-2.25 2.25H6a2.25 2.25 0 01-2.25-2.25V6zM3.75 15.75A2.25 2.25 0 016 13.5h2.25a2.25 2.25 0 012.25 2.25V18a2.25 2.25 0 01-2.25 2.25H6A2.25 2.25 0 013.75 18v-2.25zM13.5 6a2.25 2.25 0 012.25-2.25H18A2.25 2.25 0 0120.25 6v2.25A2.25 2.25 0 0118 10.5h-2.25a2.25 2.25 0 01-2.25-2.25V6zM13.5 15.75a2.25 2.25 0 012.25-2.25H18a2.25 2.25 0 012.25 2.25V18A2.25 2.25 0 0118 20.25h-2.25A2.25 2.25 0 0113.5 18v-2.25z"/></svg>
        Dashboard
      </a>
      <a href="{{ route('admin.pengumuman.index') }}" class="menu {{ request()->routeIs('admin.pengumuman.*') ? 'menu-aktif' : '' }}">
        <svg class="w-5 h-5 shrink-0" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10.34 15.84c-.688-.06-1.386-.09-2.09-.09H7.5a4.5 4.5 0 110-9h.75c.704 0 1.402-.03 2.09-.09m0 9.18c.253.962.584 1.892.985 2.783.247.55.06 1.21-.463 1.511l-.657.38c-.551.318-1.26.117-1.527-.461a20.845 20.845 0 01-1.44-4.282m3.102.069a18.03 18.03 0 01-.59-4.59c0-1.586.205-3.124.59-4.59m0 9.18a23.848 23.848 0 018.835 2.535M10.34 6.66a23.847 23.847 0 008.835-2.535m0 0A23.74 23.74 0 0018.795 3m.38 1.125a23.91 23.91 0 011.014 5.395m-1.014 8.855c-.118.38-.245.754-.38 1.125m.38-1.125a23.91 23.91 0 001.014-5.395m0-3.46c.495.413.811 1.035.811 1.73 0 .695-.316 1.317-.811 1.73m0-3.46a24.347 24.347 0 010 3.46"/></svg>
        Pengumuman
      </a>
      <a href="{{ route('admin.berita.index') }}" class="menu {{ request()->routeIs('admin.berita.*') ? 'menu-aktif' : '' }}">
        <svg class="w-5 h-5 shrink-0" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M14.857 17.082a23.848 23.848 0 005.454-1.31A8.967 8.967 0 0118 9.75v-.7V9A6 6 0 006 9v.75a8.967 8.967 0 01-2.312 6.022c1.733.64 3.56 1.085 5.455 1.31m5.714 0a24.255 24.255 0 01-5.714 0m5.714 0a3 3 0 11-5.714 0"/></svg>
        Berita Penting
        @if(($lencana['berita'] ?? 0) > 0)
        <span class="ml-auto inline-flex items-center justify-center min-w-[20px] h-5 px-1.5 rounded-full bg-amber-400 text-amber-950 text-[10px] font-extrabold shadow-md shadow-amber-500/40">{{ $lencana['berita'] }}</span>
        @endif
      </a>
      <a href="{{ route('admin.aspirasi.index') }}" class="menu {{ request()->routeIs('admin.aspirasi.*') ? 'menu-aktif' : '' }}">
        <svg class="w-5 h-5 shrink-0" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M8.625 12a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0H8.25m4.125 0a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0H12m4.125 0a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0h-.375M21 12c0 4.556-4.03 8.25-9 8.25a9.764 9.764 0 01-2.555-.337A5.972 5.972 0 015.41 20.97a5.969 5.969 0 01-.474-.065 4.48 4.48 0 00.978-2.025c.09-.457-.133-.901-.467-1.226C3.93 16.178 3 14.189 3 12c0-4.556 4.03-8.25 9-8.25s9 3.694 9 8.25z"/></svg>
        Aspirasi Warga
        @if(auth()->user()->isPakRt() && ($lencana['aspirasi'] ?? 0) > 0)
        <span class="ml-auto inline-flex items-center justify-center min-w-[20px] h-5 px-1.5 rounded-full bg-rose-500 text-white text-[10px] font-extrabold shadow-md shadow-rose-500/40">{{ $lencana['aspirasi'] }}</span>
        @endif
        @if(!auth()->user()->isPakRt())
        <span class="ml-auto inline-flex items-center gap-1 text-[10px] font-bold rounded-full px-2 py-0.5 {{ request()->routeIs('admin.aspirasi.*') ? 'bg-amber-400 text-amber-950 border border-amber-500 shadow-sm' : 'bg-amber-400/25 border border-amber-200/40 text-amber-100' }}">
          <svg class="w-3 h-3" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 10.5V6.75a4.5 4.5 0 10-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 002.25-2.25v-6.75a2.25 2.25 0 00-2.25-2.25H6.75a2.25 2.25 0 00-2.25 2.25v6.75a2.25 2.25 0 002.25 2.25z"/></svg>
          Terkunci
        </span>
        @endif
      </a>
      <a href="{{ route('admin.warga.index') }}" class="menu {{ request()->routeIs('admin.warga.*') ? 'menu-aktif' : '' }}">
        <svg class="w-5 h-5 shrink-0" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15 19.128a9.38 9.38 0 002.625.372 9.337 9.337 0 004.121-.952 4.125 4.125 0 00-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 018.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0111.964-3.07M12 6.375a3.375 3.375 0 11-6.75 0 3.375 3.375 0 016.75 0zm8.25 2.25a2.625 2.625 0 11-5.25 0 2.625 2.625 0 015.25 0z"/></svg>
        Data Warga
        @if(($lencana['warga'] ?? 0) > 0)
        <span class="ml-auto inline-flex items-center justify-center min-w-[20px] h-5 px-1.5 rounded-full bg-sky-400 text-sky-950 text-[10px] font-extrabold shadow-md shadow-sky-500/40">{{ $lencana['warga'] }}</span>
        @endif
      </a>
      <a href="{{ route('admin.tagihan.index') }}" class="menu {{ request()->routeIs('admin.tagihan.*') ? 'menu-aktif' : '' }}">
        <svg class="w-5 h-5 shrink-0" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M2.25 18.75a60.07 60.07 0 0115.797 2.101c.727.198 1.453-.342 1.453-1.096V18.75M3.75 4.5v.75A.75.75 0 013 6h-.75m0 0v-.375c0-.621.504-1.125 1.125-1.125H20.25M2.25 6v9m18-10.5v.75c0 .414.336.75.75.75h.75m-1.5-1.5h.375c.621 0 1.125.504 1.125 1.125v9.75c0 .621-.504 1.125-1.125 1.125h-.375m1.5-1.5H21a.75.75 0 00-.75.75v.75m0 0H3.75a1.125 1.125 0 01-1.125-1.125V15m1.5 1.5v-.75A.75.75 0 003 15h-.75M15 10.5a3 3 0 11-6 0 3 3 0 016 0zm3 0h.008v.008H18V10.5zm-12 0h.008v.008H6V10.5z"/></svg>
        Tagihan Langganan
      </a>
      @if(auth()->user()->isPakRt())
      <a href="{{ route('admin.pengurus.index') }}" class="menu {{ request()->routeIs('admin.pengurus.*') ? 'menu-aktif' : '' }}">
        <svg class="w-5 h-5 shrink-0" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75m-3-7.036A11.959 11.959 0 013.598 6 11.99 11.99 0 003 9.749c0 5.592 3.824 10.29 9 11.623 5.176-1.332 9-6.03 9-11.622 0-1.31-.21-2.571-.598-3.751h-.152c-3.196 0-6.1-1.248-8.25-3.285z"/></svg>
        Kelola Pengurus
      </a>
      @endif
    </nav>

    <div class="relative p-4 pt-0">
      <div class="kaca rounded-2xl px-4 py-3 text-[11px] leading-relaxed text-blue-100">
        <span class="font-bold text-white">Satu pintu resmi lingkungan.</span><br>
        Pengumuman, berita penting, dan aspirasi warga {{ auth()->user()->rt->label() }} terkelola dari sini.
      </div>
      <form method="POST" action="{{ route('pengurus.logout') }}" data-konfirmasi="Keluar dari dashboard sekarang? Sesi kamu akan berakhir, dan untuk masuk lagi kamu perlu membuka halaman login pengurus." class="mt-3">
        @csrf
        <button class="w-full flex items-center justify-center gap-2 rounded-xl bg-white/10 border border-white/20 hover:bg-red-500/85 hover:border-red-300/40 transition-all py-2.5 text-sm font-bold">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15.75 9V5.25A2.25 2.25 0 0013.5 3h-6a2.25 2.25 0 00-2.25 2.25v13.5A2.25 2.25 0 007.5 21h6a2.25 2.25 0 002.25-2.25V15m3 0l3-3m0 0l-3-3m3 3H9"/></svg>
          Keluar
        </button>
      </form>
    </div>
  </aside>

  {{-- ============ KONTEN ============ --}}
  <div class="flex-1 min-w-0 flex flex-col">
    <header class="kepala sticky top-0 z-20 overflow-hidden shadow-lg shadow-blue-950/25">
      <div class="kisi absolute inset-0 pointer-events-none"></div>
      <div class="absolute -top-24 right-32 w-72 h-72 rounded-full bg-sky-400/20 blur-3xl pointer-events-none"></div>
      <div class="relative max-w-[1440px] mx-auto w-full px-5 lg:px-8 py-4 flex items-center gap-4">
        <div class="min-w-0">
          <h1 class="text-lg lg:text-xl font-extrabold text-white truncate">@yield('judul', 'Dashboard')</h1>
          <p class="text-xs text-blue-200 font-medium">{{ now()->locale('id')->translatedFormat('l, d F Y') }}</p>
        </div>
        <div class="ml-auto flex items-center gap-3">
          <span class="hidden sm:inline-flex items-center gap-1.5 text-xs font-bold bg-white/10 border border-white/20 text-blue-50 rounded-full px-3 py-1.5 backdrop-blur">
            <svg class="w-3.5 h-3.5 text-sky-300" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15 10.5a3 3 0 11-6 0 3 3 0 016 0z"/><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 10.5c0 7.142-7.5 11.25-7.5 11.25S4.5 17.642 4.5 10.5a7.5 7.5 0 1115 0z"/></svg>
            {{ auth()->user()->rt->label() }}
          </span>
          <a href="{{ route('admin.profil.edit') }}" class="flex items-center gap-2.5 bg-white/10 border border-white/20 hover:bg-white/20 rounded-full pl-1.5 pr-3.5 py-1.5 backdrop-blur transition-all" title="Ubah profil">
            @if(auth()->user()->foto_url)
            <img src="{{ auth()->user()->foto_url }}" alt="Foto {{ auth()->user()->nama }}" class="w-7 h-7 rounded-full object-cover ring-2 ring-white/40">
            @else
            <span class="w-7 h-7 rounded-full bg-gradient-to-br from-sky-400 to-blue-700 text-white flex items-center justify-center text-xs font-extrabold ring-2 ring-white/40">{{ strtoupper(substr(auth()->user()->nama, 0, 1)) }}</span>
            @endif
            <span class="text-xs font-bold text-white hidden lg:block">{{ auth()->user()->nama }}</span>
          </a>
        </div>
      </div>
    </header>

    <main class="flex-1 w-full max-w-[1440px] mx-auto px-5 lg:px-8 py-6 lg:py-8">
      @yield('konten')
    </main>

    <footer class="w-full max-w-[1440px] mx-auto px-5 lg:px-8 pb-6 text-[11px] text-slate-400 font-medium">
      Info Warga — {{ auth()->user()->rt->label() }} • Kelompok 1
    </footer>
  </div>
</div>

{{-- ============ POPUP BERHASIL (TOAST) ============ --}}
@if(session('sukses'))
<div id="toastSukses" class="toast-masuk fixed top-5 right-5 z-[80] w-[calc(100%-2.5rem)] max-w-sm bg-white border border-emerald-200 rounded-2xl shadow-2xl shadow-emerald-900/10 overflow-hidden">
  <div class="flex items-start gap-3 px-4 py-3.5">
    <span class="w-9 h-9 rounded-full bg-emerald-100 text-emerald-600 flex items-center justify-center shrink-0">
      <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
    </span>
    <div class="min-w-0 flex-1 pt-0.5">
      <div class="text-sm font-extrabold text-slate-800 leading-tight">Berhasil</div>
      <p class="text-[13px] text-slate-500 font-medium leading-snug mt-0.5">{{ session('sukses') }}</p>
    </div>
    <button type="button" id="tutupToast" class="text-slate-300 hover:text-slate-500 transition-colors shrink-0" aria-label="Tutup pemberitahuan">
      <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12"/></svg>
    </button>
  </div>
  <div class="h-1 bg-emerald-100"><div class="h-full bg-emerald-500 bar-jalan"></div></div>
</div>
@endif

{{-- ============ MODAL KONFIRMASI ============ --}}
<div id="modalKonfirmasi" class="fixed inset-0 z-[90] hidden items-center justify-center p-4 bg-slate-950/50 backdrop-blur-[3px]">
  <div class="modal-masuk bg-white rounded-3xl shadow-2xl w-full max-w-sm p-6 text-center">
    <span id="ikonKonfirmasi" class="mx-auto w-14 h-14 rounded-full bg-blue-50 text-blue-600 ring-8 ring-blue-50/60 flex items-center justify-center">
      <svg class="w-7 h-7" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9.879 7.519c1.171-1.025 3.071-1.025 4.242 0 1.172 1.025 1.172 2.687 0 3.712-.203.179-.43.326-.67.442-.745.361-1.45.999-1.45 1.827v.75M21 12a9 9 0 11-18 0 9 9 0 0118 0zm-9 5.25h.008v.008H12v-.008z"/></svg>
    </span>
    <h3 id="judulKonfirmasi" class="mt-4 text-lg font-extrabold text-slate-900">Konfirmasi Dulu</h3>
    <p id="teksKonfirmasi" class="mt-1.5 text-sm text-slate-500 font-medium leading-relaxed"></p>
    <div class="mt-6 grid grid-cols-2 gap-2.5">
      <button type="button" id="btnBatalKonfirmasi" class="px-4 py-2.5 bg-white border border-slate-300 hover:border-slate-400 rounded-xl font-bold text-sm text-slate-600 transition-all">Batal</button>
      <button type="button" id="btnYaKonfirmasi" class="px-4 py-2.5 bg-blue-700 hover:bg-blue-800 text-white rounded-xl font-bold text-sm shadow-sm transition-all">Ya, Lanjutkan</button>
    </div>
  </div>
</div>

<script>
(function () {
  // --- Modal konfirmasi untuk form ber-atribut data-konfirmasi ---
  var modal = document.getElementById('modalKonfirmasi');
  var teks = document.getElementById('teksKonfirmasi');
  var judul = document.getElementById('judulKonfirmasi');
  var ikon = document.getElementById('ikonKonfirmasi');
  var btnYa = document.getElementById('btnYaKonfirmasi');
  var formAktif = null;
  function tutupModal() { modal.classList.add('hidden'); modal.classList.remove('flex'); formAktif = null; }
  document.querySelectorAll('form[data-konfirmasi]').forEach(function (f) {
    f.addEventListener('submit', function (e) {
      if (f.dataset.terkonfirmasi) { return; }
      e.preventDefault();
      formAktif = f;
      teks.textContent = f.dataset.konfirmasi;
      var bahaya = f.dataset.konfirmasiTipe === 'bahaya';
      judul.textContent = bahaya ? 'Yakin Hapus?' : 'Konfirmasi Dulu';
      ikon.className = 'mx-auto w-14 h-14 rounded-full flex items-center justify-center ' + (bahaya ? 'bg-red-50 text-red-500 ring-8 ring-red-50/60' : 'bg-blue-50 text-blue-600 ring-8 ring-blue-50/60');
      btnYa.className = 'px-4 py-2.5 text-white rounded-xl font-bold text-sm shadow-sm transition-all ' + (bahaya ? 'bg-red-600 hover:bg-red-700' : 'bg-blue-700 hover:bg-blue-800');
      btnYa.textContent = bahaya ? 'Ya, Hapus' : 'Ya, Lanjutkan';
      modal.classList.remove('hidden'); modal.classList.add('flex');
    });
  });
  document.getElementById('btnBatalKonfirmasi').addEventListener('click', tutupModal);
  modal.addEventListener('click', function (e) { if (e.target === modal) { tutupModal(); } });
  document.addEventListener('keydown', function (e) { if (e.key === 'Escape' && formAktif) { tutupModal(); } });
  btnYa.addEventListener('click', function () {
    if (!formAktif) { return; }
    var f = formAktif;
    f.dataset.terkonfirmasi = '1';
    tutupModal();
    f.requestSubmit();
  });

  // --- Toast berhasil: hilang otomatis ---
  var toast = document.getElementById('toastSukses');
  if (toast) {
    var sembunyikan = function () { toast.classList.add('toast-hilang'); setTimeout(function () { toast.remove(); }, 420); };
    setTimeout(sembunyikan, 4600);
    var tombol = document.getElementById('tutupToast');
    if (tombol) { tombol.addEventListener('click', function () { toast.remove(); }); }
  }
})();
</script>
</body>
</html>
