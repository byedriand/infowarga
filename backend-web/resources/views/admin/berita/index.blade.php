@extends('layouts.admin')
@section('judul', 'Berita Penting')
@section('konten')
@php
  $warnaKategori = [
    'duka' => 'bg-slate-700 text-white ring-slate-600',
    'keamanan' => 'bg-amber-100 text-amber-800 ring-amber-200',
    'darurat' => 'bg-red-600 text-white ring-red-500',
    'fasilitas' => 'bg-sky-100 text-sky-800 ring-sky-200',
    'lainnya' => 'bg-slate-100 text-slate-600 ring-slate-200',
  ];
  $pilVerif = [
    'terverifikasi' => ['bg-emerald-100 text-emerald-800 ring-emerald-200', 'Terverifikasi'],
    'ditolak' => ['bg-red-100 text-red-700 ring-red-200', 'Ditolak'],
    'menunggu' => ['bg-amber-100 text-amber-800 ring-amber-200', 'Menunggu Verifikasi'],
  ];
@endphp
<div class="muncul flex flex-wrap items-end gap-4">
  <div>
    <div class="inline-flex items-center gap-2 text-[11px] font-extrabold tracking-[0.14em] uppercase text-rose-700 bg-rose-100/80 border border-rose-200 rounded-full px-3 py-1">
      <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M14.857 17.082a23.848 23.848 0 005.454-1.31A8.967 8.967 0 0118 9.75v-.7V9A6 6 0 006 9v.75a8.967 8.967 0 01-2.312 6.022c1.733.64 3.56 1.085 5.455 1.31m5.714 0a24.255 24.255 0 01-5.714 0m5.714 0a3 3 0 11-5.714 0"/></svg>
      Berita Penting
    </div>
    <h2 class="mt-2.5 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">Berita Penting</h2>
    <p class="mt-1 text-sm text-slate-500 font-medium">Berita duka, keamanan, darurat, dan fasilitas — terverifikasi Pak RT sebelum sampai ke warga.</p>
  </div>
  <a href="{{ route('admin.berita.create') }}" class="muncul ml-auto inline-flex items-center gap-2 bg-gradient-to-r from-rose-600 to-red-500 hover:from-rose-700 hover:to-red-600 text-white text-sm font-bold rounded-xl px-4 py-2.5 shadow-lg shadow-rose-600/25 transition-all hover:-translate-y-0.5" style="animation-delay:80ms">
    <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/></svg>
    Terbitkan Berita
  </a>
</div>

<div class="kartu mt-6 overflow-hidden">
  <ul class="divide-y divide-slate-100">
    @forelse($list as $b)
    @php $verif = $pilVerif[$b->status_verifikasi] ?? ['bg-slate-100 text-slate-600 ring-slate-200', $b->status_verifikasi]; @endphp
    <li class="muncul p-5 lg:px-6 flex flex-wrap items-start gap-4 hover:bg-rose-50/40 transition-colors" style="animation-delay:{{ 100 + $loop->index * 70 }}ms">
      <div class="min-w-0 flex-1">
        <div class="flex flex-wrap items-center gap-2">
          <span class="text-[10px] font-extrabold uppercase tracking-wide rounded-full px-2.5 py-1 ring-1 {{ $warnaKategori[strtolower($b->kategori)] ?? 'bg-slate-100 text-slate-600 ring-slate-200' }}">{{ $b->kategori }}</span>
          <span class="text-[10px] font-extrabold uppercase tracking-wide rounded-full px-2.5 py-1 ring-1 {{ $verif[0] }}">{{ $verif[1] }}</span>
        </div>
        <div class="font-bold text-slate-800 mt-2">{{ $b->judul }}</div>
        <p class="text-sm text-slate-500 font-medium mt-1 leading-relaxed">{{ \Illuminate\Support\Str::limit($b->deskripsi, 160) }}</p>
        <div class="flex flex-wrap items-center gap-x-2 gap-y-1 mt-2 text-[11px] text-slate-400 font-medium">
          <span>{{ $b->tanggal_laporan->format('d M Y H:i') }}</span>
          <span class="w-0.5 h-0.5 rounded-full bg-slate-300"></span>
          <span>{{ $b->pelapor->nama }}</span>
        </div>
      </div>
      <div class="flex flex-col gap-2 shrink-0 text-sm w-32">
        <a href="{{ route('admin.berita.edit', $b) }}" class="px-3 py-2 bg-white border border-slate-300 hover:border-blue-400 hover:text-blue-700 rounded-xl font-bold text-center transition-all">Ubah</a>
        @if(auth()->user()->isPakRt() && $b->status_verifikasi === 'menunggu')
        <form method="POST" action="{{ route('admin.berita.verifikasi', $b) }}">
          @csrf
          <input type="hidden" name="status_verifikasi" value="terverifikasi">
          <button class="w-full px-3 py-2 bg-gradient-to-r from-emerald-500 to-teal-600 hover:from-emerald-600 hover:to-teal-700 text-white rounded-xl font-bold shadow-md shadow-emerald-500/25 transition-all">Verifikasi</button>
        </form>
        <form method="POST" action="{{ route('admin.berita.verifikasi', $b) }}">
          @csrf
          <input type="hidden" name="status_verifikasi" value="ditolak">
          <button class="w-full px-3 py-2 bg-white border border-red-200 text-red-600 hover:bg-red-600 hover:text-white rounded-xl font-bold transition-all">Tolak</button>
        </form>
        @endif
        <form method="POST" action="{{ route('admin.berita.destroy', $b) }}" onsubmit="return confirm('Hapus berita ini?')">
          @csrf @method('DELETE')
          <button class="w-full px-3 py-2 bg-white border border-red-200 text-red-600 hover:bg-red-600 hover:text-white rounded-xl font-bold transition-all">Hapus</button>
        </form>
      </div>
    </li>
    @empty
    <li class="px-6 py-14 text-center">
      <div class="text-sm font-bold text-slate-600">Belum ada berita penting</div>
      <p class="text-xs text-slate-400 mt-1">Klik "Terbitkan Berita" untuk membuat berita pertama.</p>
    </li>
    @endforelse
  </ul>
</div>
<div class="mt-5">{{ $list->links() }}</div>
@endsection
