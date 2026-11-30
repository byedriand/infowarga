@extends('layouts.admin')
@section('judul', 'Dashboard')
@section('konten')
@php
  $warnaStatus = [
    'menunggu' => 'bg-amber-100 text-amber-800 ring-amber-200',
    'divalidasi' => 'bg-sky-100 text-sky-800 ring-sky-200',
    'diterima' => 'bg-blue-100 text-blue-800 ring-blue-200',
    'dapat_ditangani_rt' => 'bg-violet-100 text-violet-800 ring-violet-200',
    'sedang_ditindaklanjuti' => 'bg-orange-100 text-orange-800 ring-orange-200',
    'selesai' => 'bg-emerald-100 text-emerald-800 ring-emerald-200',
  ];
  $alurStatus = array_keys(\App\Models\Aspirasi::STATUS_ALUR);
  $kartu = [
    ['label' => 'Warga Terdaftar', 'nilai' => $statistik['warga'], 'grad' => 'from-blue-500 to-blue-700', 'bayangan' => 'shadow-blue-500/30', 'ikon' => 'M15 19.128a9.38 9.38 0 002.625.372 9.337 9.337 0 004.121-.952 4.125 4.125 0 00-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 018.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0111.964-3.07M12 6.375a3.375 3.375 0 11-6.75 0 3.375 3.375 0 016.75 0zm8.25 2.25a2.625 2.625 0 11-5.25 0 2.625 2.625 0 015.25 0z'],
    ['label' => 'Pengumuman', 'nilai' => $statistik['pengumuman'], 'grad' => 'from-cyan-400 to-sky-600', 'bayangan' => 'shadow-sky-500/30', 'ikon' => 'M10.34 15.84c-.688-.06-1.386-.09-2.09-.09H7.5a4.5 4.5 0 110-9h.75c.704 0 1.402-.03 2.09-.09m0 9.18c.253.962.584 1.892.985 2.783.247.55.06 1.21-.463 1.511l-.657.38c-.551.318-1.26.117-1.527-.461a20.845 20.845 0 01-1.44-4.282m3.102.069a18.03 18.03 0 01-.59-4.59c0-1.586.205-3.124.59-4.59m0 9.18a23.848 23.848 0 018.835 2.535M10.34 6.66a23.847 23.847 0 008.835-2.535m0 0A23.74 23.74 0 0018.795 3m.38 1.125a23.91 23.91 0 011.014 5.395m-1.014 8.855c-.118.38-.245.754-.38 1.125m.38-1.125a23.91 23.91 0 001.014-5.395m0-3.46c.495.413.811 1.035.811 1.73 0 .695-.316 1.317-.811 1.73m0-3.46a24.347 24.347 0 010 3.46'],
    ['label' => 'Berita Penting', 'nilai' => $statistik['berita'], 'grad' => 'from-rose-500 to-red-600', 'bayangan' => 'shadow-rose-500/30', 'ikon' => 'M14.857 17.082a23.848 23.848 0 005.454-1.31A8.967 8.967 0 0118 9.75v-.7V9A6 6 0 006 9v.75a8.967 8.967 0 01-2.312 6.022c1.733.64 3.56 1.085 5.455 1.31m5.714 0a24.255 24.255 0 01-5.714 0m5.714 0a3 3 0 11-5.714 0'],
    ['label' => 'Aspirasi Masuk', 'nilai' => $statistik['aspirasi_masuk'], 'grad' => 'from-violet-500 to-purple-700', 'bayangan' => 'shadow-violet-500/30', 'ikon' => 'M8.625 12a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0H8.25m4.125 0a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0H12m4.125 0a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0h-.375M21 12c0 4.556-4.03 8.25-9 8.25a9.764 9.764 0 01-2.555-.337A5.972 5.972 0 015.41 20.97a5.969 5.969 0 01-.474-.065 4.48 4.48 0 00.978-2.025c.09-.457-.133-.901-.467-1.226C3.93 16.178 3 14.189 3 12c0-4.556 4.03-8.25 9-8.25s9 3.694 9 8.25z'],
    ['label' => 'Aspirasi Menunggu', 'nilai' => $statistik['aspirasi_menunggu'], 'grad' => 'from-amber-400 to-orange-600', 'bayangan' => 'shadow-amber-500/30', 'ikon' => 'M12 6v6h4.5m4.5 0a9 9 0 11-18 0 9 9 0 0118 0z'],
  ];
@endphp

{{-- ============ KEPALA HALAMAN ============ --}}
<div class="muncul flex flex-wrap items-end gap-4">
  <div class="min-w-0">
    <div class="inline-flex items-center gap-2 text-[11px] font-extrabold tracking-[0.14em] uppercase text-blue-700 bg-blue-100/80 border border-blue-200 rounded-full px-3 py-1">
      <span class="w-1.5 h-1.5 rounded-full bg-emerald-500 animate-pulse"></span>
      Dashboard Pengurus
    </div>
    <h2 class="mt-2.5 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">Ringkasan Monitoring</h2>
    <p class="mt-1 text-sm text-slate-500 font-medium">{{ $user->rt->label() }} — pantau pengumuman, berita penting, dan aspirasi warga dari satu tempat.</p>
  </div>
  <div class="ml-auto flex flex-wrap gap-2.5">
    <a href="{{ route('admin.berita.create') }}" class="inline-flex items-center gap-2 bg-white border border-slate-300 hover:border-blue-300 hover:text-blue-800 text-slate-700 text-sm font-bold rounded-xl px-4 py-2.5 shadow-sm transition-all hover:-translate-y-0.5">
      <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/></svg>
      Buat Berita
    </a>
    <a href="{{ route('admin.pengumuman.create') }}" class="inline-flex items-center gap-2 bg-gradient-to-r from-blue-700 to-sky-500 hover:from-blue-800 hover:to-sky-600 text-white text-sm font-bold rounded-xl px-4 py-2.5 shadow-lg shadow-blue-600/25 transition-all hover:-translate-y-0.5">
      <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/></svg>
      Buat Pengumuman
    </a>
  </div>
</div>

{{-- ============ KARTU STATISTIK ============ --}}
<div class="grid grid-cols-2 md:grid-cols-3 xl:grid-cols-5 gap-4 mt-6">
  @foreach($kartu as $i => $k)
  <div class="muncul kartu p-5 transition-all duration-300 hover:-translate-y-1 hover:shadow-xl" style="animation-delay:{{ 60 + $i * 70 }}ms">
    <span class="inline-flex w-11 h-11 rounded-2xl bg-gradient-to-br {{ $k['grad'] }} text-white items-center justify-center shadow-lg {{ $k['bayangan'] }}">
      <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="{{ $k['ikon'] }}"/></svg>
    </span>
    <div class="mt-3.5 text-[34px] leading-none font-extrabold text-slate-900">{{ $k['nilai'] }}</div>
    <div class="mt-1.5 text-[13px] font-semibold text-slate-500">{{ $k['label'] }}</div>
  </div>
  @endforeach
</div>

{{-- ============ PANEL BAWAH ============ --}}
<div class="grid lg:grid-cols-5 gap-6 mt-6 items-start">

  <section class="muncul kartu lg:col-span-3 overflow-hidden" style="animation-delay:200ms">
    <div class="flex items-center gap-3 px-6 pt-5 pb-4">
      <span class="w-9 h-9 rounded-xl bg-violet-100 text-violet-700 flex items-center justify-center">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M8.625 12a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0H8.25m4.125 0a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0H12m4.125 0a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0h-.375M21 12c0 4.556-4.03 8.25-9 8.25a9.764 9.764 0 01-2.555-.337A5.972 5.972 0 015.41 20.97a5.969 5.969 0 01-.474-.065 4.48 4.48 0 00.978-2.025c.09-.457-.133-.901-.467-1.226C3.93 16.178 3 14.189 3 12c0-4.556 4.03-8.25 9-8.25s9 3.694 9 8.25z"/></svg>
      </span>
      <div>
        <h3 class="font-extrabold text-slate-900 leading-tight">Aspirasi Terbaru</h3>
        <p class="text-xs text-slate-400 font-medium">Klik judul untuk membuka detailnya.</p>
      </div>
      <a href="{{ route('admin.aspirasi.index') }}" class="ml-auto text-xs font-bold text-blue-700 hover:text-blue-900 inline-flex items-center gap-1">Lihat Semua
        <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M8.25 4.5l7.5 7.5-7.5 7.5"/></svg>
      </a>
    </div>
    <ul class="divide-y divide-slate-100">
      @forelse($aspirasiTerbaru as $a)
      @php $tahap = array_search($a->status, $alurStatus); @endphp
      <li class="flex items-center gap-3.5 px-6 py-4 hover:bg-blue-50/50 transition-colors">
        @if($a->pengirim->foto)<img src="{{ $a->pengirim->foto_url }}" alt="Foto {{ $a->pengirim->nama }}" class="w-10 h-10 rounded-full object-cover ring-2 ring-sky-100 shrink-0">@else<span class="w-10 h-10 rounded-full bg-gradient-to-br from-sky-400 to-blue-700 text-white flex items-center justify-center text-sm font-extrabold shrink-0">{{ strtoupper(substr($a->pengirim->nama, 0, 1)) }}</span>@endif
        <div class="min-w-0 flex-1">
          @if($user->isPakRt())
            <a class="font-bold text-slate-800 hover:text-blue-700 transition-colors block truncate" href="{{ route('admin.aspirasi.show', $a) }}">{{ $a->judul }}</a>
          @else
            <span class="font-bold text-slate-800 block truncate">{{ $a->judul }}</span>
            <span class="flex items-center gap-1 text-[11px] text-slate-400 font-medium mt-0.5">
              <svg class="w-3 h-3" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 10.5V6.75a4.5 4.5 0 10-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 002.25-2.25v-6.75a2.25 2.25 0 00-2.25-2.25H6.75a2.25 2.25 0 00-2.25 2.25v6.75a2.25 2.25 0 002.25 2.25z"/></svg>
              Isi aspirasi terkunci — hanya Pak RT yang dapat melihat.
            </span>
          @endif
          <div class="flex flex-wrap items-center gap-x-2 gap-y-1 mt-1 text-[11px] text-slate-400 font-medium">
            <span>{{ $a->pengirim->nama }}</span>
            <span class="w-0.5 h-0.5 rounded-full bg-slate-300"></span>
            <span>{{ $a->created_at->format('d M Y H:i') }}</span>
            @if($tahap !== false)
            <span class="w-0.5 h-0.5 rounded-full bg-slate-300"></span>
            <span>Tahap {{ $tahap + 1 }} dari 6</span>
            @endif
          </div>
          @if($tahap !== false)
          <div class="mt-2 h-1.5 w-44 max-w-full rounded-full bg-slate-100 overflow-hidden">
            <div class="h-full rounded-full bg-gradient-to-r from-blue-600 to-sky-400" style="width:{{ round(($tahap + 1) / 6 * 100) }}%"></div>
          </div>
          @endif
        </div>
        <span class="shrink-0 text-[11px] font-bold rounded-full px-2.5 py-1 ring-1 {{ $warnaStatus[$a->status] ?? 'bg-slate-100 text-slate-600 ring-slate-200' }}">{{ $a->labelStatus() }}</span>
      </li>
      @empty
      <li class="px-6 py-10 text-center">
        <div class="text-sm font-bold text-slate-600">Belum ada aspirasi masuk</div>
        <p class="text-xs text-slate-400 mt-1">Aspirasi warga akan muncul di sini begitu terkirim dari aplikasi.</p>
      </li>
      @endforelse
    </ul>
  </section>

  <div class="lg:col-span-2 space-y-6">
    @if($statistik['aspirasi_menunggu'] > 0)
    <section class="muncul rounded-[1.4rem] p-5 bg-gradient-to-br from-amber-50 to-orange-50 border border-amber-200 shadow-sm" style="animation-delay:280ms">
      <div class="flex items-start gap-3.5">
        <span class="w-10 h-10 rounded-2xl bg-gradient-to-br from-amber-400 to-orange-500 text-white flex items-center justify-center shadow-lg shadow-amber-500/30 shrink-0">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 6v6h4.5m4.5 0a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
        </span>
        <div class="min-w-0">
          <h3 class="font-extrabold text-amber-900 leading-snug">{{ $statistik['aspirasi_menunggu'] }} aspirasi menunggu diproses</h3>
          <p class="text-xs text-amber-700/90 font-medium mt-1 leading-relaxed">Aspirasi ini baru masuk dan belum divalidasi. Warga memantau statusnya dari aplikasi.</p>
          @if($user->isPakRt())
          <a href="{{ route('admin.aspirasi.index') }}" class="inline-flex items-center gap-1.5 mt-3 bg-amber-500 hover:bg-amber-600 text-white text-xs font-bold rounded-lg px-3.5 py-2 shadow-md shadow-amber-500/30 transition-all hover:-translate-y-0.5">Proses Sekarang
            <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M13.5 4.5L21 12l-7.5 7.5M21 12H3"/></svg>
          </a>
          @endif
        </div>
      </div>
    </section>
    @else
    <section class="muncul rounded-[1.4rem] p-5 bg-gradient-to-br from-emerald-50 to-teal-50 border border-emerald-200 shadow-sm" style="animation-delay:280ms">
      <div class="flex items-start gap-3.5">
        <span class="w-10 h-10 rounded-2xl bg-gradient-to-br from-emerald-400 to-teal-600 text-white flex items-center justify-center shadow-lg shadow-emerald-500/30 shrink-0">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75L11.25 15 15 9.75M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
        </span>
        <div>
          <h3 class="font-extrabold text-emerald-900 leading-snug">Semua aspirasi sudah ditangani</h3>
          <p class="text-xs text-emerald-700/90 font-medium mt-1 leading-relaxed">Tidak ada aspirasi yang menunggu. Kerja bagus — lingkungan terpantau rapi.</p>
        </div>
      </div>
    </section>
    @endif

    <section class="muncul kartu p-6" style="animation-delay:340ms">
      <div class="flex items-center gap-3">
        <span class="w-9 h-9 rounded-xl bg-blue-100 text-blue-700 flex items-center justify-center">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 6v6h4.5m4.5 0a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
        </span>
        <div>
          <h3 class="font-extrabold text-slate-900 leading-tight">Riwayat Aktivitas</h3>
          <p class="text-xs text-slate-400 font-medium">Jejak terbaru pengurus di dashboard.</p>
        </div>
      </div>
      <ul class="mt-5">
        @forelse($aktivitas as $log)
        <li class="relative pl-6 pb-5 last:pb-0">
          @if(!$loop->last)<span class="absolute left-[5px] top-3 bottom-0 w-px bg-slate-200"></span>@endif
          <span class="absolute left-0 top-1.5 w-[11px] h-[11px] rounded-full bg-blue-600 ring-4 ring-blue-100"></span>
          <div class="text-sm font-bold text-slate-700 leading-snug">{{ $log->aktivitas }}@if($log->keterangan)<span class="font-medium text-slate-500"> — {{ $log->keterangan }}</span>@endif</div>
          <div class="text-[11px] text-slate-400 font-medium mt-0.5">{{ $log->label_pelaku }} • {{ $log->created_at->format('d M Y H:i') }}</div>
        </li>
        @empty
        <li class="text-sm text-slate-500 font-medium">Belum ada aktivitas.</li>
        @endforelse
      </ul>
    </section>
  </div>
</div>
@endsection
