<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Masuk Pengurus — Info Warga</title>
<script src="https://cdn.tailwindcss.com"></script>
<script>
tailwind.config = { theme: { extend: { fontFamily: { sans: ['"Plus Jakarta Sans"','ui-sans-serif','system-ui'] } } } }
</script>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<style>
  body{font-family:'Plus Jakarta Sans',sans-serif}
  .kisi{
    background-image:linear-gradient(rgba(255,255,255,.055) 1px,transparent 1px),linear-gradient(90deg,rgba(255,255,255,.055) 1px,transparent 1px);
    background-size:44px 44px;
    animation:geserKisi 14s linear infinite;
  }
  @keyframes geserKisi{from{background-position:0 0,0 0}to{background-position:44px 44px,44px 44px}}
  .gumpal{position:absolute;border-radius:9999px;filter:blur(70px);opacity:.5;animation:melayang 11s ease-in-out infinite}
  @keyframes melayang{0%,100%{transform:translateY(0) translateX(0) scale(1)}50%{transform:translateY(-26px) translateX(14px) scale(1.07)}}
  @keyframes munculNaik{from{opacity:0;transform:translateY(26px)}to{opacity:1;transform:translateY(0)}}
  .muncul{animation:munculNaik .8s cubic-bezier(.22,.8,.32,1) both}
  .muncul-1{animation-delay:.08s}.muncul-2{animation-delay:.18s}.muncul-3{animation-delay:.28s}.muncul-4{animation-delay:.4s}.muncul-5{animation-delay:.52s}
  @keyframes goyang{10%,90%{transform:translateX(-1px)}20%,80%{transform:translateX(2px)}30%,50%,70%{transform:translateX(-4px)}40%,60%{transform:translateX(4px)}}
  .goyang{animation:goyang .5s ease both}
  .medali{animation:melayang 7s ease-in-out infinite}
  .isian{transition:border-color .2s, box-shadow .2s, background-color .2s}
  .isian:focus{border-color:#2563eb;box-shadow:0 0 0 4px rgba(37,99,235,.16),0 8px 20px -10px rgba(37,99,235,.35);outline:none;background-color:#fff}
  .tombol-masuk{position:relative;overflow:hidden;transition:transform .2s, box-shadow .2s}
  .tombol-masuk:hover{transform:translateY(-2px);box-shadow:0 16px 32px -10px rgba(29,78,216,.6)}
  .tombol-masuk:active{transform:translateY(0)}
  .tombol-masuk::after{content:'';position:absolute;top:0;left:-80%;width:50%;height:100%;background:linear-gradient(100deg,transparent,rgba(255,255,255,.45),transparent);transform:skewX(-20deg);transition:left .6s ease}
  .tombol-masuk:hover::after{left:130%}
  .tombol-masuk:hover .panah{transform:translateX(4px)}
  .panah{transition:transform .25s ease}
  .kartu-peran{transition:transform .25s ease, background-color .25s ease, box-shadow .25s ease}
  .kartu-peran:hover{transform:translateY(-3px);background-color:rgba(255,255,255,.16);box-shadow:0 14px 26px -14px rgba(2,6,23,.55)}
  .cincin-gradien{background:linear-gradient(140deg,rgba(125,211,252,.9),rgba(255,255,255,.35) 40%,rgba(59,130,246,.75));padding:1.5px;border-radius:2.1rem;box-shadow:0 30px 60px -18px rgba(2,6,23,.65),0 0 0 1px rgba(255,255,255,.08),0 0 44px -6px rgba(56,189,248,.45)}
  @keyframes denyut{0%,100%{opacity:1;transform:scale(1)}50%{opacity:.45;transform:scale(.8)}}
  .denyut{animation:denyut 1.6s ease-in-out infinite}
  .chip-demo{transition:all .2s ease}
  .chip-demo:hover{transform:translateY(-2px);border-color:#93c5fd;background-color:#eff6ff;box-shadow:0 10px 18px -10px rgba(37,99,235,.4)}
  #panggung{perspective:1400px}
  #kartuMasuk{transform-style:preserve-3d;will-change:transform}
</style>
</head>
<body class="min-h-screen relative overflow-hidden bg-blue-950 text-slate-800 flex items-center justify-center px-4 py-10">

  <!-- Latar: gradien + kisi bergerak + gumpalan cahaya (bahasa visual landing page) -->
  <div class="absolute inset-0 bg-gradient-to-br from-blue-950 via-blue-800 to-sky-600"></div>
  <div class="absolute inset-0 kisi"></div>
  <div class="gumpal bg-sky-400 w-96 h-96 -top-24 -left-24"></div>
  <div class="gumpal bg-blue-500 w-[28rem] h-[28rem] -bottom-40 -right-24" style="animation-delay:-4s"></div>
  <div class="gumpal bg-cyan-300 w-64 h-64 top-1/3 right-1/4" style="animation-delay:-7s;opacity:.35"></div>
  <div class="gumpal bg-indigo-400 w-72 h-72 -bottom-24 left-1/4" style="animation-delay:-2s;opacity:.3"></div>

  @php($logo = 'data:image/webp;base64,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')


  <main id="panggung" class="relative w-full max-w-4xl muncul">
    <div class="cincin-gradien">
    <div id="kartuMasuk" class="grid md:grid-cols-5 rounded-[2rem] overflow-hidden bg-white/95 backdrop-blur">

      <!-- Panel merek -->
      <aside class="md:col-span-2 relative bg-gradient-to-b from-blue-800 via-blue-900 to-blue-950 text-white p-7 md:p-8 overflow-hidden">
        <div class="absolute inset-0 kisi opacity-60"></div>
        <div class="gumpal bg-sky-400 w-56 h-56 -top-16 -right-16" style="opacity:.35"></div>
        <div class="relative">
          <div class="flex items-center gap-3 muncul muncul-1">
            <img src="{{ $logo }}" alt="Logo Info Warga" class="medali w-12 h-12 rounded-2xl shadow-lg shadow-blue-950/40 ring-1 ring-white/40 bg-white">
            <div>
              <div class="font-extrabold text-lg leading-tight">Info Warga</div>
              <div class="text-[11px] text-sky-200 tracking-wide">Dashboard Web Pengurus</div>
            </div>
          </div>

          <div class="mt-5 inline-flex items-center gap-2.5 rounded-full bg-white/10 ring-1 ring-white/20 pl-3 pr-3.5 py-1.5 backdrop-blur-sm muncul muncul-2">
            <span class="relative flex w-2.5 h-2.5">
              <span class="denyut absolute inline-flex w-full h-full rounded-full bg-emerald-400"></span>
              <span class="relative inline-flex w-2.5 h-2.5 rounded-full bg-emerald-400"></span>
            </span>
            <span class="text-[11px] font-bold tracking-wide text-emerald-200">SISTEM AKTIF</span>
            <span class="w-px h-3.5 bg-white/25"></span>
            <span id="jamWib" class="text-[11px] font-bold tabular-nums text-sky-100">--:--:-- WIB</span>
          </div>

          <h1 class="mt-6 text-2xl font-extrabold leading-snug muncul muncul-2">Inspirasi, Aspirasi, <span class="text-transparent bg-clip-text bg-gradient-to-r from-sky-300 to-cyan-200">Harmoni.</span></h1>
          <p class="mt-2 text-sm text-blue-100/85 leading-relaxed muncul muncul-2">Ruang kerja resmi pengurus RT 005 / RW 012 untuk mengelola informasi lingkungan.</p>

          <div class="mt-6 space-y-3 muncul muncul-3">
            <div class="kartu-peran rounded-2xl bg-white/10 ring-1 ring-white/15 p-3.5 backdrop-blur-sm">
              <div class="flex items-center gap-2.5 font-bold text-sm">
                <span class="w-8 h-8 rounded-xl bg-gradient-to-br from-sky-400 to-blue-600 flex items-center justify-center shadow-md shadow-blue-950/40 shrink-0">
                  <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75m-3-7.036A11.959 11.959 0 013.598 6 11.99 11.99 0 003 9.749c0 5.592 3.824 10.29 9 11.623 5.176-1.332 9-6.03 9-11.622 0-1.31-.21-2.571-.598-3.751h-.152c-3.196 0-6.1-1.248-8.25-3.285z"/></svg>
                </span>
                Pak RT — Admin Utama
              </div>
              <p class="mt-1.5 text-xs text-blue-100/80 leading-relaxed">Melihat semua aspirasi, mengubah statusnya, dan memverifikasi berita penting.</p>
            </div>
            <div class="kartu-peran rounded-2xl bg-white/10 ring-1 ring-white/15 p-3.5 backdrop-blur-sm">
              <div class="flex items-center gap-2.5 font-bold text-sm">
                <span class="w-8 h-8 rounded-xl bg-gradient-to-br from-cyan-400 to-sky-600 flex items-center justify-center shadow-md shadow-blue-950/40 shrink-0">
                  <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z"/></svg>
                </span>
                Sekretaris RT — Pendamping
              </div>
              <p class="mt-1.5 text-xs text-blue-100/80 leading-relaxed">Menerbitkan pengumuman &amp; berita operasional. Isi aspirasi warga tetap terkunci.</p>
            </div>
          </div>

          <p class="mt-6 flex items-start gap-2 text-[11px] leading-relaxed text-blue-200/75 muncul muncul-4">
            <svg class="w-4 h-4 mt-px shrink-0" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 10.5V6.75a4.5 4.5 0 10-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 002.25-2.25v-6.75a2.25 2.25 0 00-2.25-2.25H6.75a2.25 2.25 0 00-2.25 2.25v6.75a2.25 2.25 0 002.25 2.25z"/></svg>
            Halaman ini tidak ditautkan dari situs publik — alamatnya hanya dibagikan kepada pengurus, sesuai ketentuan proposal.
          </p>
        </div>
      </aside>

      <!-- Panel formulir -->
      <section class="md:col-span-3 p-7 md:p-9 relative">
        <div class="absolute top-0 right-0 w-40 h-40 bg-sky-100/70 rounded-full blur-3xl pointer-events-none"></div>
        <div class="relative muncul muncul-1">
          <div class="flex items-center gap-3">
            <span class="w-11 h-11 rounded-2xl bg-gradient-to-br from-blue-700 to-sky-500 flex items-center justify-center shadow-lg shadow-blue-600/30 shrink-0">
              <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15.75 9V5.25A2.25 2.25 0 0013.5 3h-6a2.25 2.25 0 00-2.25 2.25v13.5A2.25 2.25 0 007.5 21h6a2.25 2.25 0 002.25-2.25V15m3 0l3-3m0 0l-3-3m3 3H9m6 6.75H15"/></svg>
            </span>
            <div>
              <h2 class="text-xl font-extrabold text-slate-800 leading-tight">Masuk Dashboard</h2>
              <p class="text-[13px] text-slate-500">Khusus Pak RT &amp; Sekretaris RT.</p>
            </div>
          </div>
          <p id="tanggalWib" class="mt-3 text-xs font-semibold text-slate-400"></p>
        </div>

        @if($errors->any())
          <div class="goyang relative mt-5 flex items-start gap-2.5 bg-red-50 border border-red-200 text-red-700 text-sm rounded-2xl px-4 py-3">
            <svg class="w-5 h-5 shrink-0 mt-px" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m-9.303 3.376c-.866 1.5.217 3.374 1.948 3.374h14.71c1.73 0 2.813-1.874 1.948-3.374L13.949 3.378c-.866-1.5-3.032-1.5-3.898 0L2.697 16.126zM12 15.75h.007v.008H12v-.008z"/></svg>
            <span>{{ $errors->first() }}</span>
          </div>
        @endif

        <form method="POST" action="{{ route('pengurus.login') }}" class="relative mt-6">
          @csrf
          <label for="email" class="block text-sm font-bold text-slate-700">Email Pengurus</label>
          <div class="relative mt-1.5">
            <svg class="w-5 h-5 absolute left-3.5 top-1/2 -translate-y-1/2 text-slate-400 pointer-events-none" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M21.75 6.75v10.5a2.25 2.25 0 01-2.25 2.25h-15a2.25 2.25 0 01-2.25-2.25V6.75m19.5 0A2.25 2.25 0 0019.5 4.5h-15a2.25 2.25 0 00-2.25 2.25m19.5 0v.243a2.25 2.25 0 01-1.07 1.916l-7.5 4.615a2.25 2.25 0 01-2.36 0L3.32 8.91a2.25 2.25 0 01-1.07-1.916V6.75"/></svg>
            <input id="email" type="email" name="email" value="{{ old('email') }}" required autofocus autocomplete="username"
              class="isian w-full border border-slate-200 rounded-2xl pl-11 pr-3.5 py-3.5 bg-slate-50/60 placeholder:text-slate-400" placeholder="pakrt@infowarga.test">
          </div>

          <label for="password" class="block mt-5 text-sm font-bold text-slate-700">Kata Sandi</label>
          <div class="relative mt-1.5">
            <svg class="w-5 h-5 absolute left-3.5 top-1/2 -translate-y-1/2 text-slate-400 pointer-events-none" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 10.5V6.75a4.5 4.5 0 10-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 002.25-2.25v-6.75a2.25 2.25 0 00-2.25-2.25H6.75a2.25 2.25 0 00-2.25 2.25v6.75a2.25 2.25 0 002.25 2.25z"/></svg>
            <input id="password" type="password" name="password" required autocomplete="current-password"
              class="isian w-full border border-slate-200 rounded-2xl pl-11 pr-12 py-3.5 bg-slate-50/60 placeholder:text-slate-400" placeholder="••••••••">
            <button type="button" id="tombolLihat" aria-label="Tampilkan kata sandi"
              class="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-blue-700 transition-colors">
              <svg id="ikonMata" class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M2.036 12.322a1.012 1.012 0 010-.639C3.423 7.51 7.36 4.5 12 4.5c4.638 0 8.573 3.007 9.963 7.178.07.207.07.431 0 .639C20.577 16.49 16.64 19.5 12 19.5c-4.638 0-8.573-3.007-9.963-7.178z"/><path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/></svg>
              <svg id="ikonMataTutup" class="w-5 h-5 hidden" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3.98 8.223A10.477 10.477 0 001.934 12C3.226 16.338 7.244 19.5 12 19.5c.993 0 1.953-.138 2.863-.395M6.228 6.228A10.45 10.45 0 0112 4.5c4.756 0 8.773 3.162 10.065 7.498a10.523 10.523 0 01-4.293 5.774M6.228 6.228L3 3m3.228 3.228l3.65 3.65m7.894 7.894L21 21m-3.228-3.228l-3.65-3.65m0 0a3 3 0 10-4.243-4.243m4.242 4.242L9.88 9.88"/></svg>
            </button>
          </div>

          @if(app()->environment('local'))
          <div class="mt-5 rounded-2xl border border-dashed border-blue-200 bg-blue-50/60 px-4 py-3">
            <div class="text-[11px] font-bold tracking-wide text-blue-700">AKUN DEMO — KLIK UNTUK ISI OTOMATIS</div>
            <div class="mt-2 flex flex-wrap gap-2">
              <button type="button" class="chip-demo isi-demo text-xs font-bold text-blue-800 bg-white border border-blue-200 rounded-full px-3.5 py-2" data-email="pakrt@infowarga.test">Pak RT — pakrt@infowarga.test</button>
              <button type="button" class="chip-demo isi-demo text-xs font-bold text-blue-800 bg-white border border-blue-200 rounded-full px-3.5 py-2" data-email="sekretaris@infowarga.test">Sekretaris — sekretaris@infowarga.test</button>
            </div>
            <p class="mt-2 text-[11px] text-slate-400">Kata sandi demo: password. Kotak ini hanya muncul di mode lokal, hilang saat production.</p>
          </div>
          @endif

          <button type="submit" class="tombol-masuk mt-7 w-full bg-gradient-to-r from-blue-800 via-blue-700 to-sky-500 text-white font-bold rounded-2xl py-4 shadow-lg shadow-blue-600/30 flex items-center justify-center gap-2">
            Masuk Dashboard
            <svg class="panah w-5 h-5" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M13.5 4.5L21 12l-7.5 7.5M21 12H3"/></svg>
          </button>
        </form>

        <div class="relative mt-7 pt-5 border-t border-slate-100 flex items-center justify-between gap-3">
          <a href="{{ route('landing') }}" class="inline-flex items-center gap-1.5 text-xs font-semibold text-blue-700 hover:text-blue-900 transition-colors">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10.5 19.5L3 12l7.5-7.5M3 12h18"/></svg>
            Kembali ke halaman utama
          </a>
          <span class="text-[11px] text-slate-400">RT 005 / RW 012 — Jl. Pluto Utara</span>
        </div>
      </section>
    </div>
    </div>

    <p class="mt-5 text-center text-[11px] text-blue-100/70 muncul muncul-5">Info Warga — RT 005 / RW 012 • Kelompok 1 Startup Digital</p>
  </main>

<script>
  const sandi = document.getElementById('password');
  const tombol = document.getElementById('tombolLihat');
  const mata = document.getElementById('ikonMata');
  const mataTutup = document.getElementById('ikonMataTutup');
  tombol.addEventListener('click', () => {
    const tampil = sandi.type === 'password';
    sandi.type = tampil ? 'text' : 'password';
    mata.classList.toggle('hidden', tampil);
    mataTutup.classList.toggle('hidden', !tampil);
    tombol.setAttribute('aria-label', tampil ? 'Sembunyikan kata sandi' : 'Tampilkan kata sandi');
  });

  // Jam & tanggal WIB berjalan (realtime)
  const elJam = document.getElementById('jamWib');
  const elTanggal = document.getElementById('tanggalWib');
  function segarkanJam() {
    const kini = new Date();
    if (elJam) elJam.textContent = kini.toLocaleTimeString('id-ID', { timeZone: 'Asia/Jakarta', hour: '2-digit', minute: '2-digit', second: '2-digit' }).replace(/\./g, ':') + ' WIB';
    if (elTanggal) elTanggal.textContent = kini.toLocaleDateString('id-ID', { timeZone: 'Asia/Jakarta', weekday: 'long', day: 'numeric', month: 'long', year: 'numeric' });
  }
  segarkanJam();
  setInterval(segarkanJam, 1000);

  // Isi otomatis akun demo (hanya dirender di mode lokal)
  document.querySelectorAll('.isi-demo').forEach(function (tombolDemo) {
    tombolDemo.addEventListener('click', function () {
      document.getElementById('email').value = tombolDemo.dataset.email;
      sandi.value = 'password';
      sandi.focus();
    });
  });

  // Efek miring halus kartu mengikuti mouse (bahasa visual landing page)
  const panggung = document.getElementById('panggung'), kartu = document.getElementById('kartuMasuk');
  if (panggung && kartu && matchMedia('(hover:hover)').matches) {
    panggung.addEventListener('mousemove', e => {
      const r = panggung.getBoundingClientRect();
      const x = (e.clientX - r.left) / r.width - 0.5, y = (e.clientY - r.top) / r.height - 0.5;
      kartu.style.transform = `rotateY(${x * 3.2}deg) rotateX(${-y * 3.2}deg)`;
    });
    panggung.addEventListener('mouseleave', () => kartu.style.transform = '');
  }
</script>
</body>
</html>
