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
            <img src="{{ $logo }}" alt="Logo Info Warga" class="medali w-12 h-12 rounded-2xl shadow-lg shadow-blue-950/40 ring-1 ring-white/40">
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
