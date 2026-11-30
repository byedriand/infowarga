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

<form method="GET" class="muncul mt-6 flex flex-wrap items-center gap-2.5" style="animation-delay:120ms">
  <div class="relative flex-1 min-w-[220px] max-w-md">
    <svg class="w-5 h-5 absolute left-3.5 top-1/2 -translate-y-1/2 text-slate-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-5.197-5.197m0 0A7.5 7.5 0 105.196 5.196a7.5 7.5 0 0010.607 10.607z"/></svg>
    <input name="cari" value="{{ request('cari') }}" placeholder="Cari di arsip berita penting..." class="w-full bg-white border border-slate-200 rounded-xl pl-11 pr-4 py-2.5 text-sm font-medium placeholder-slate-400 shadow-sm focus:outline-none focus:ring-4 focus:ring-rose-100 focus:border-rose-400 transition">
  </div>
  <button class="px-5 py-2.5 bg-rose-600 hover:bg-rose-700 text-white rounded-xl font-bold text-sm shadow-md shadow-rose-600/20 transition-all">Cari</button>
  @if(request('cari'))
  <a href="{{ route('admin.berita.index') }}" class="px-4 py-2.5 bg-white border border-slate-300 hover:border-slate-400 rounded-xl font-bold text-sm text-slate-600 transition-all">Reset</a>
  @endif
  <span class="ml-auto text-xs text-slate-400 font-semibold">{{ $list->total() }} berita tersimpan di arsip — halaman {{ $list->currentPage() }} dari {{ $list->lastPage() }}</span>
</form>

<div class="kartu mt-4 overflow-hidden">
  <ul class="divide-y divide-slate-100">
    @forelse($list as $b)
    @php $verif = $pilVerif[$b->status_verifikasi] ?? ['bg-slate-100 text-slate-600 ring-slate-200', $b->status_verifikasi]; @endphp
    <li class="muncul p-5 lg:px-6 flex flex-wrap items-start gap-4 hover:bg-rose-50/40 transition-colors" style="animation-delay:{{ 100 + $loop->index * 70 }}ms">
      @if($b->gambar_url && $b->lampiran_gambar)
      <img src="{{ $b->gambar_url }}" alt="Foto lampiran {{ $b->judul }}" class="w-14 h-14 rounded-2xl object-cover border border-slate-200 shrink-0">
      @elseif($b->gambar_url)
      <span class="w-14 h-14 rounded-2xl bg-blue-100 text-blue-700 flex items-center justify-center shrink-0" title="{{ $b->lampiran_nama }}"><svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="1.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z"/></svg></span>
      @endif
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
          <span class="inline-flex text-[10px] font-bold rounded-full px-2 py-0.5 {{ $b->pelapor->peran === 'pak_rt' ? 'bg-blue-100 text-blue-700' : 'bg-cyan-100 text-cyan-700' }}">{{ $b->pelapor->peran === 'pak_rt' ? 'Pak RT' : 'Sekretaris' }}</span>
        </div>
      </div>
      <div class="flex flex-col gap-2 shrink-0 text-sm w-32">
        <a href="{{ route('admin.berita.edit', $b) }}" class="px-3 py-2 bg-white border border-slate-300 hover:border-blue-400 hover:text-blue-700 rounded-xl font-bold text-center transition-all">Ubah</a>
        @if(auth()->user()->isPakRt() && $b->status_verifikasi === 'menunggu')
        <form method="POST" action="{{ route('admin.berita.verifikasi', $b) }}" data-konfirmasi="Verifikasi berita ini? Berita langsung tampil di aplikasi warga dan mengirim notifikasi.">
          @csrf
          <input type="hidden" name="status_verifikasi" value="terverifikasi">
          <button class="w-full px-3 py-2 bg-gradient-to-r from-emerald-500 to-teal-600 hover:from-emerald-600 hover:to-teal-700 text-white rounded-xl font-bold shadow-md shadow-emerald-500/25 transition-all">Verifikasi</button>
        </form>
        <form method="POST" action="{{ route('admin.berita.verifikasi', $b) }}" data-konfirmasi="Tolak berita ini? Berita tidak akan tampil ke warga.">
          @csrf
          <input type="hidden" name="status_verifikasi" value="ditolak">
          <button class="w-full px-3 py-2 bg-white border border-red-200 text-red-600 hover:bg-red-600 hover:text-white rounded-xl font-bold transition-all">Tolak</button>
        </form>
        @endif
        <form method="POST" action="{{ route('admin.berita.destroy', $b) }}" data-konfirmasi="Berita ini akan dihapus permanen dari arsip. Tindakan ini tidak dapat dibatalkan." data-konfirmasi-tipe="bahaya">
          @csrf @method('DELETE')
          <button class="w-full px-3 py-2 bg-white border border-red-200 text-red-600 hover:bg-red-600 hover:text-white rounded-xl font-bold transition-all">Hapus</button>
        </form>
      </div>
    </li>
    @empty
    <li class="px-6 py-14 text-center">
      @if(request('cari'))
      <div class="text-sm font-bold text-slate-600">Tidak ditemukan untuk "{{ request('cari') }}"</div>
      <p class="text-xs text-slate-400 mt-1">Coba kata kunci lain, atau klik Reset untuk melihat semua arsip.</p>
      @else
      <div class="text-sm font-bold text-slate-600">Belum ada berita penting</div>
      <p class="text-xs text-slate-400 mt-1">Klik "Terbitkan Berita" untuk membuat berita pertama.</p>
      @endif
    </li>
    @endforelse
  </ul>
</div>
<div class="mt-5">{{ $list->links() }}</div>
@endsection
