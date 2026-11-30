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
              <span class="inline-flex items-center gap-1 mt-1.5 text-[10.5px] font-bold bg-sky-400/20 border border-sky-200/30 text-sky-100 rounded-full px-2 py-0.5">
                <svg class="w-3 h-3" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75m-3-7.036A11.959 11.959 0 013.598 6 11.99 11.99 0 003 9.749c0 5.592 3.824 10.29 9 11.623 5.176-1.332 9-6.03 9-11.622 0-1.31-.21-2.571-.598-3.751h-.152c-3.196 0-6.1-1.248-8.25-3.285z"/></svg>
                {{ auth()->user()->peran === 'pak_rt' ? 'Pak RT — Admin Utama' : 'Sekretaris RT' }}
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
        <span class="ml-auto inline-flex items-center gap-1 text-[10px] font-bold bg-amber-400/25 border border-amber-200/40 text-amber-100 rounded-full px-2 py-0.5">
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
    <header class="sticky top-0 z-20 bg-[#EDF2FA]/85 backdrop-blur-md border-b border-slate-200/70">
      <div class="max-w-[1440px] mx-auto w-full px-5 lg:px-8 py-4 flex items-center gap-4">
        <div class="min-w-0">
          <h1 class="text-lg lg:text-xl font-extrabold text-slate-900 truncate">@yield('judul', 'Dashboard')</h1>
          <p class="text-xs text-slate-500 font-medium">{{ now()->locale('id')->translatedFormat('l, d F Y') }}</p>
        </div>
        <div class="ml-auto flex items-center gap-3">
          <span class="hidden sm:inline-flex items-center gap-1.5 text-xs font-bold bg-white border border-slate-200 text-blue-800 rounded-full px-3 py-1.5 shadow-sm">
            <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15 10.5a3 3 0 11-6 0 3 3 0 016 0z"/><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 10.5c0 7.142-7.5 11.25-7.5 11.25S4.5 17.642 4.5 10.5a7.5 7.5 0 1115 0z"/></svg>
            {{ auth()->user()->rt->label() }}
          </span>
          <a href="{{ route('admin.profil.edit') }}" class="flex items-center gap-2.5 bg-white border border-slate-200 hover:border-blue-300 rounded-full pl-1.5 pr-3.5 py-1.5 shadow-sm transition-all" title="Ubah profil">
            @if(auth()->user()->foto_url)
            <img src="{{ auth()->user()->foto_url }}" alt="Foto {{ auth()->user()->nama }}" class="w-7 h-7 rounded-full object-cover">
            @else
            <span class="w-7 h-7 rounded-full bg-gradient-to-br from-sky-400 to-blue-700 text-white flex items-center justify-center text-xs font-extrabold">{{ strtoupper(substr(auth()->user()->nama, 0, 1)) }}</span>
            @endif
            <span class="text-xs font-bold text-slate-700 hidden lg:block">{{ auth()->user()->nama }}</span>
          </a>
        </div>
      </div>
    </header>

    <main class="flex-1 w-full max-w-[1440px] mx-auto px-5 lg:px-8 py-6 lg:py-8">
      @yield('konten')
    </main>

    <footer class="w-full max-w-[1440px] mx-auto px-5 lg:px-8 pb-6 text-[11px] text-slate-400 font-medium">
      Info Warga — {{ auth()->user()->rt->label() }} • Kelompok 1 Startup Digital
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
