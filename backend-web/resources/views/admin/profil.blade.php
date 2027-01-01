@extends('layouts.admin')
@section('judul', 'Profil Saya')
@section('konten')
<div class="muncul">
  <div class="inline-flex items-center gap-2 text-[11px] font-extrabold tracking-[0.14em] uppercase text-blue-700 bg-blue-100/80 border border-blue-200 rounded-full px-3 py-1">
    <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M17.982 18.725A7.488 7.488 0 0012 15.75a7.488 7.488 0 00-5.982 2.975m11.963 0a9 9 0 10-11.963 0m11.963 0A8.966 8.966 0 0112 21a8.966 8.966 0 01-5.982-2.275M15 9.75a3 3 0 11-6 0 3 3 0 016 0z"/></svg>
    Profil Saya
  </div>
  <h2 class="mt-2.5 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">Profil Saya</h2>
  <p class="mt-1 text-sm text-slate-500 font-medium">Kelola foto, data akun, dan kata sandi akun pengurus Anda.</p>
</div>

<div class="grid lg:grid-cols-2 gap-6 mt-6 items-start">
  <form method="POST" enctype="multipart/form-data" action="{{ route('admin.profil.update') }}" data-konfirmasi="Simpan perubahan profil ini? Foto dan data baru langsung tampil di dashboard." class="muncul kartu p-6 lg:p-7" style="animation-delay:100ms">
    @csrf
    @method('PUT')
    <h3 class="font-extrabold text-slate-900">Data &amp; Foto Profil</h3>

    @if($errors->any() && !$errors->hasAny(['kata_sandi_lama', 'kata_sandi_baru']))
    <div class="mt-4 bg-red-50 border border-red-200 text-red-700 rounded-2xl px-4 py-3.5 text-sm font-medium">
      <ul class="list-disc list-inside space-y-0.5">
        @foreach($errors->all() as $e)<li>{{ $e }}</li>@endforeach
      </ul>
    </div>
    @endif

    <div class="flex items-center gap-4 mt-5">
      @if($user->foto_url)
      <img id="fotoSaatIni" src="{{ $user->foto_url }}" alt="Foto profil {{ $user->nama }}" class="w-20 h-20 rounded-full object-cover ring-4 ring-blue-100 shadow-md">
      @else
      <span id="fotoSaatIni" class="w-20 h-20 rounded-full bg-gradient-to-br from-sky-400 to-blue-700 text-white flex items-center justify-center text-2xl font-extrabold ring-4 ring-blue-100 shadow-md">{{ strtoupper(substr($user->nama, 0, 1)) }}</span>
      @endif
      <img id="pratinjauFoto" alt="Pratinjau foto baru" class="hidden w-20 h-20 rounded-full object-cover ring-4 ring-emerald-100 shadow-md">
      <div class="min-w-0">
        <div class="font-bold text-slate-800 truncate">{{ $user->nama }}</div>
        <div class="text-xs text-slate-400 font-medium">{{ $user->peran === 'pak_rt' ? 'Pak RT — Admin Utama' : 'Pengurus RT' }} • {{ $user->rt->label() }}</div>
        @if($user->foto)
        <label class="mt-2 flex items-center gap-2 text-xs font-semibold text-red-600 cursor-pointer"><input type="checkbox" name="hapus_foto" value="1" class="rounded border-slate-300"> Hapus foto profil</label>
        @endif
      </div>
    </div>

    <label class="block mt-5 text-sm font-bold text-slate-700">Foto Baru</label>
    <input type="file" name="foto" accept="image/*" class="mt-1.5 w-full border border-slate-200 rounded-xl px-3 py-2 text-sm text-slate-500 font-medium bg-white file:mr-3 file:px-4 file:py-1.5 file:rounded-lg file:border-0 file:bg-blue-50 file:text-blue-700 file:font-bold file:text-xs hover:file:bg-blue-100 transition">
    <p class="text-[11px] text-slate-400 font-medium mt-1.5">JPG, PNG, atau WebP — maks 20 MB. Foto tampil di sidebar dan kepala halaman dashboard.</p>
    <script>
      document.querySelector('input[name="foto"]').addEventListener('change', function (e) {
        var f = e.target.files[0], img = document.getElementById('pratinjauFoto'), lama = document.getElementById('fotoSaatIni');
        if (f) { img.src = URL.createObjectURL(f); img.classList.remove('hidden'); lama.classList.add('hidden'); }
      });
    </script>

    <label class="block mt-5 text-sm font-bold text-slate-700">Nama Lengkap</label>
    <input name="nama" value="{{ old('nama', $user->nama) }}" required class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition">

    <label class="block mt-5 text-sm font-bold text-slate-700">Email</label>
    <input type="email" name="email" value="{{ old('email', $user->email) }}" required class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition">
    <p class="text-[11px] text-slate-400 font-medium mt-1.5">Email ini dipakai untuk masuk dashboard — perubahan berlaku pada login berikutnya.</p>

    <label class="block mt-5 text-sm font-bold text-slate-700">No. HP</label>
    <input name="nomor_hp" value="{{ old('nomor_hp', $user->nomor_hp) }}" placeholder="Mis. 0812xxxxxxx" class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium placeholder-slate-400 focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition">

    <button class="mt-6 inline-flex items-center gap-2 bg-gradient-to-r from-blue-700 to-sky-500 hover:from-blue-800 hover:to-sky-600 text-white px-6 py-2.5 rounded-xl font-bold text-sm shadow-lg shadow-blue-600/25 transition-all hover:-translate-y-0.5">
      <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
      Simpan Profil
    </button>
  </form>

  <form method="POST" action="{{ route('admin.profil.sandi') }}" data-konfirmasi="Ganti kata sandi sekarang? Setelah ini, masuk dashboard memakai kata sandi baru." class="muncul kartu p-6 lg:p-7" style="animation-delay:180ms">
    @csrf
    @method('PUT')
    <h3 class="font-extrabold text-slate-900">Ganti Kata Sandi</h3>
    <p class="text-xs text-slate-400 font-medium mt-1">Ganti kata sandi awal dari tim dengan kata sandi Anda sendiri.</p>

    @if($errors->hasAny(['kata_sandi_lama', 'kata_sandi_baru']))
    <div class="mt-4 bg-red-50 border border-red-200 text-red-700 rounded-2xl px-4 py-3.5 text-sm font-medium">
      <ul class="list-disc list-inside space-y-0.5">
        @foreach($errors->all() as $e)<li>{{ $e }}</li>@endforeach
      </ul>
    </div>
    @endif

    <label class="block mt-5 text-sm font-bold text-slate-700">Kata Sandi Lama</label>
    <input type="password" name="kata_sandi_lama" required autocomplete="current-password" class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition">

    <label class="block mt-5 text-sm font-bold text-slate-700">Kata Sandi Baru</label>
    <input type="password" name="kata_sandi_baru" required autocomplete="new-password" class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition">
    <p class="text-[11px] text-slate-400 font-medium mt-1.5">Minimal 8 karakter.</p>

    <label class="block mt-5 text-sm font-bold text-slate-700">Ulangi Kata Sandi Baru</label>
    <input type="password" name="kata_sandi_baru_confirmation" required autocomplete="new-password" class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition">

    <button class="mt-6 inline-flex items-center gap-2 bg-slate-900 hover:bg-slate-800 text-white px-6 py-2.5 rounded-xl font-bold text-sm shadow-lg shadow-slate-900/20 transition-all hover:-translate-y-0.5">
      <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 10.5V6.75a4.5 4.5 0 10-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 002.25-2.25v-6.75a2.25 2.25 0 00-2.25-2.25H6.75a2.25 2.25 0 00-2.25 2.25v6.75a2.25 2.25 0 002.25 2.25z"/></svg>
      Ubah Kata Sandi
    </button>
  </form>
</div>
@endsection
<script>
// Mata lihat sandi + meter kekuatan untuk semua kolom kata sandi baru
document.querySelectorAll('input[type="password"]').forEach(function (inp) {
  var bungkus = document.createElement('div');
  bungkus.className = 'relative';
  inp.parentNode.insertBefore(bungkus, inp);
  bungkus.appendChild(inp);
  inp.style.paddingRight = '2.75rem';
  var tombol = document.createElement('button');
  tombol.type = 'button';
  tombol.setAttribute('aria-label', 'Tampilkan kata sandi');
  tombol.className = 'absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-blue-600 transition';
  tombol.innerHTML = '<svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7Z"/><circle cx="12" cy="12" r="3"/></svg>';
  tombol.addEventListener('click', function () {
    var tampil = inp.type === 'password';
    inp.type = tampil ? 'text' : 'password';
    tombol.setAttribute('aria-label', tampil ? 'Sembunyikan kata sandi' : 'Tampilkan kata sandi');
    tombol.style.color = tampil ? '#2563eb' : '';
  });
  bungkus.appendChild(tombol);

  var nama = inp.name || '';
  if (nama.indexOf('baru') !== -1 && nama.indexOf('confirmation') === -1 || nama === 'password' && inp.minLength >= 8) {
    var meter = document.createElement('div');
    meter.innerHTML = '<div style="height:6px;border-radius:999px;background:#e2e8f0;overflow:hidden;margin-top:8px">' +
      '<div class="isi-meter" style="height:100%;width:0;border-radius:999px;transition:width .35s ease,background .35s ease"></div></div>' +
      '<div class="teks-meter" style="font-size:11px;font-weight:700;margin-top:5px;color:#94a3b8">Kekuatan kata sandi</div>';
    bungkus.parentNode.insertBefore(meter, bungkus.nextSibling);
    var isi = meter.querySelector('.isi-meter');
    var teks = meter.querySelector('.teks-meter');
    inp.addEventListener('input', function () {
      var v = inp.value, skor = 0;
      if (v.length >= 8) skor++;
      if (v.length >= 12) skor++;
      if (/[a-z]/.test(v) && /[A-Z]/.test(v)) skor++;
      if (/\d/.test(v)) skor++;
      if (/[^A-Za-z0-9]/.test(v)) skor++;
      var tahap = [
        [0, '#e2e8f0', 'Kekuatan kata sandi'],
        [20, '#ef4444', 'Sangat lemah — tambah panjang & variasi'],
        [40, '#f97316', 'Lemah — campur huruf besar, angka, simbol'],
        [60, '#eab308', 'Sedang — hampir kuat'],
        [80, '#22c55e', 'Kuat'],
        [100, '#16a34a', 'Sangat kuat']
      ][v.length ? Math.max(1, skor) : 0];
      isi.style.width = tahap[0] + '%';
      isi.style.background = tahap[1];
      teks.textContent = tahap[2];
      teks.style.color = v.length ? tahap[1] : '#94a3b8';
    });
  }
});
</script>
