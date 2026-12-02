@extends('layouts.admin')
@section('judul', 'Aspirasi Warga')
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
@endphp
<div class="muncul">
  <div class="inline-flex items-center gap-2 text-[11px] font-extrabold tracking-[0.14em] uppercase text-violet-700 bg-violet-100/80 border border-violet-200 rounded-full px-3 py-1">
    <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M8.625 12a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0H8.25m4.125 0a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0H12m4.125 0a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0h-.375M21 12c0 4.556-4.03 8.25-9 8.25a9.764 9.764 0 01-2.555-.337A5.972 5.972 0 015.41 20.97a5.969 5.969 0 01-.474-.065 4.48 4.48 0 00.978-2.025c.09-.457-.133-.901-.467-1.226C3.93 16.178 3 14.189 3 12c0-4.556 4.03-8.25 9-8.25s9 3.694 9 8.25z"/></svg>
    Aspirasi Warga
  </div>
  <h2 class="mt-2.5 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">Aspirasi Warga</h2>
  <p class="mt-1 text-sm text-slate-500 font-medium">Usulan dan laporan warga beserta tahap penanganannya.</p>
</div>

@if(!$bisaLihatIsi)
<div class="muncul mt-5 flex items-start gap-3 bg-gradient-to-br from-amber-50 to-orange-50 border border-amber-200 text-amber-800 rounded-[1.4rem] px-5 py-4 text-sm font-medium shadow-sm" style="animation-delay:90ms">
  <span class="w-9 h-9 rounded-xl bg-gradient-to-br from-amber-400 to-orange-500 text-white flex items-center justify-center shadow-md shadow-amber-500/30 shrink-0">
    <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 10.5V6.75a4.5 4.5 0 10-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 002.25-2.25v-6.75a2.25 2.25 0 00-2.25-2.25H6.75a2.25 2.25 0 00-2.25 2.25v6.75a2.25 2.25 0 002.25 2.25z"/></svg>
  </span>
  <p class="leading-relaxed">Anda masuk sebagai Sekretaris RT. <b>Isi aspirasi warga bersifat rahasia</b> dan hanya dapat dibuka Pak RT. Dari halaman ini Anda dapat memantau jumlah dan status aspirasi, sementara publikasi pengumuman dan berita penting tetap dapat Anda kelola.</p>
</div>
@endif

<div class="muncul mt-6 flex flex-wrap items-center gap-2" style="animation-delay:100ms">
  <a href="{{ route('admin.aspirasi.index') }}" class="px-4 py-2 rounded-full text-sm font-bold {{ !$tampilArsip ? 'bg-violet-600 text-white shadow-md shadow-violet-600/25' : 'bg-white border border-slate-200 text-slate-500 hover:border-violet-300' }} transition">Daftar Aktif</a>
  <a href="{{ route('admin.aspirasi.index', ['arsip' => 1]) }}" class="px-4 py-2 rounded-full text-sm font-bold {{ $tampilArsip ? 'bg-violet-600 text-white shadow-md shadow-violet-600/25' : 'bg-white border border-slate-200 text-slate-500 hover:border-violet-300' }} transition">Arsip @if($jumlahArsip) <span class="ml-1.5 text-[11px] font-extrabold {{ $tampilArsip ? 'bg-white/25 text-white' : 'bg-violet-100 text-violet-700' }} rounded-full px-2 py-0.5">{{ $jumlahArsip }}</span> @endif</a>
  @if($tampilArsip)<span class="text-xs text-slate-400 font-medium ml-1">Data di arsip tetap tersimpan utuh — hapus permanen hanya bisa dari sini.</span>@endif
</div>

<form method="GET" class="muncul mt-6 flex flex-wrap items-center gap-2.5" style="animation-delay:110ms">
  @if($tampilArsip)<input type="hidden" name="arsip" value="1">@endif
  <div class="relative flex-1 min-w-[200px] max-w-md">
    <svg class="w-5 h-5 absolute left-3.5 top-1/2 -translate-y-1/2 text-slate-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-5.197-5.197m0 0A7.5 7.5 0 105.196 5.196a7.5 7.5 0 0010.607 10.607z"/></svg>
    <input name="cari" value="{{ request('cari') }}" placeholder="Cari judul, isi, atau nama warga..." class="w-full bg-white border border-slate-200 rounded-xl pl-11 pr-4 py-2.5 text-sm font-medium placeholder-slate-400 shadow-sm focus:outline-none focus:ring-4 focus:ring-violet-100 focus:border-violet-400 transition">
  </div>
  <select name="status" class="bg-white border border-slate-200 rounded-xl px-3.5 py-2.5 text-sm font-medium shadow-sm focus:outline-none focus:ring-4 focus:ring-violet-100 focus:border-violet-400 transition">
    <option value="">Semua Status</option>
    @foreach(\App\Models\Aspirasi::STATUS_ALUR as $val => $label)
    <option value="{{ $val }}" @selected(request('status') === $val)>{{ $label }}</option>
    @endforeach
  </select>
  <button class="px-5 py-2.5 bg-violet-600 hover:bg-violet-700 text-white rounded-xl font-bold text-sm shadow-sm transition-all">Terapkan</button>
  @if(request('cari') || request('status'))
  <a href="{{ route('admin.aspirasi.index') }}" class="px-4 py-2.5 bg-white border border-slate-300 hover:border-slate-400 rounded-xl font-bold text-sm text-slate-600 transition-all">Reset</a>
  @endif
  <span class="ml-auto text-xs text-slate-400 font-semibold">{{ $list->total() }} aspirasi{{ $tampilArsip ? ' di arsip' : '' }} — halaman {{ $list->currentPage() }} dari {{ $list->lastPage() }}</span>
</form>

<div class="kartu mt-4 overflow-hidden">
  <ul class="divide-y divide-slate-100">
    @forelse($list as $a)
    @php $tahap = array_search($a->status, $alurStatus); @endphp
    <li class="muncul p-5 lg:px-6 flex flex-wrap items-start gap-4 hover:bg-violet-50/40 transition-colors" style="animation-delay:{{ 120 + $loop->index * 70 }}ms">
      @if($a->pengirim->foto)<img src="{{ $a->pengirim->foto_url }}" alt="Foto {{ $a->pengirim->nama }}" class="w-11 h-11 rounded-full object-cover ring-2 ring-violet-100 shadow-lg shadow-violet-500/20 shrink-0">@else<span class="w-11 h-11 rounded-full bg-gradient-to-br from-violet-500 to-purple-700 text-white flex items-center justify-center font-extrabold shadow-lg shadow-violet-500/25 shrink-0">{{ strtoupper(substr($a->pengirim->nama, 0, 1)) }}</span>@endif
      <div class="min-w-0 flex-1">
        @if($bisaLihatIsi)
          <a href="{{ route('admin.aspirasi.show', $a) }}" class="font-bold text-slate-800 hover:text-blue-700 transition-colors">{{ $a->judul }}</a>
          <p class="text-sm text-slate-500 font-medium mt-1 leading-relaxed">{{ \Illuminate\Support\Str::limit($a->isi, 140) }}</p>
        @else
          <span class="font-bold text-slate-800">{{ $a->judul }}</span>
          <p class="flex items-center gap-1.5 text-sm text-slate-400 font-medium mt-1">
            <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.5 10.5V6.75a4.5 4.5 0 10-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 002.25-2.25v-6.75a2.25 2.25 0 00-2.25-2.25H6.75a2.25 2.25 0 00-2.25 2.25v6.75a2.25 2.25 0 002.25 2.25z"/></svg>
            Isi aspirasi terkunci untuk Sekretaris RT.
          </p>
        @endif
        <div class="flex flex-wrap items-center gap-x-2 gap-y-1 mt-2 text-[11px] text-slate-400 font-medium">
          <span class="inline-flex text-[10px] font-bold uppercase tracking-wide bg-slate-100 text-slate-600 rounded-full px-2 py-0.5">{{ ucfirst($a->kategori) }}</span>
          <span>{{ $a->pengirim->nama }}</span>
          <span class="w-0.5 h-0.5 rounded-full bg-slate-300"></span>
          <span>{{ $a->created_at->format('d M Y H:i') }}</span>
          @if($tahap !== false)
          <span class="w-0.5 h-0.5 rounded-full bg-slate-300"></span>
          <span>Tahap {{ $tahap + 1 }} dari 6</span>
          @endif
        </div>
        @if($tahap !== false)
        <div class="mt-2.5 h-1.5 w-48 max-w-full rounded-full bg-slate-100 overflow-hidden">
          <div class="h-full rounded-full bg-gradient-to-r from-violet-500 to-purple-400" style="width:{{ round(($tahap + 1) / 6 * 100) }}%"></div>
        </div>
        @endif
      </div>
      <div class="flex flex-col items-end gap-2 shrink-0">
        <span class="text-[11px] font-bold rounded-full px-2.5 py-1 ring-1 {{ $warnaStatus[$a->status] ?? 'bg-slate-100 text-slate-600 ring-slate-200' }}">{{ $a->labelStatus() }}</span>
        @if($bisaLihatIsi)
        <a href="{{ route('admin.aspirasi.show', $a) }}" class="inline-flex items-center gap-1.5 px-3.5 py-2 bg-gradient-to-r from-blue-700 to-sky-500 hover:from-blue-800 hover:to-sky-600 text-white rounded-xl text-xs font-bold shadow-md shadow-blue-600/25 transition-all hover:-translate-y-0.5">
          Buka &amp; Proses
          <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M13.5 4.5L21 12l-7.5 7.5M21 12H3"/></svg>
        </a>
        @endif
        @if($bisaLihatIsi && !$tampilArsip && $a->status === 'selesai')
        <form method="POST" action="{{ route('admin.aspirasi.arsipkan', $a) }}" data-konfirmasi="Arsipkan aspirasi selesai ini? Daftar aktif jadi rapi, data tetap tersimpan dan bisa dikembalikan dari tab Arsip.">
          @csrf
          <button class="inline-flex items-center gap-1.5 px-3.5 py-2 bg-white border border-slate-200 hover:border-violet-300 hover:text-violet-700 text-slate-500 rounded-xl text-xs font-bold transition-all"><svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M20.25 7.5l-.625 10.632a2.25 2.25 0 01-2.247 2.118H6.622a2.25 2.25 0 01-2.247-2.118L3.75 7.5M10 11.25h4M3.375 7.5h17.25c.621 0 1.125-.504 1.125-1.125v-1.5c0-.621-.504-1.125-1.125-1.125H3.375c-.621 0-1.125.504-1.125 1.125v1.5c0 .621.504 1.125 1.125 1.125z"/></svg> Arsipkan</button>
        </form>
        @endif
        @if($bisaLihatIsi && $tampilArsip)
        <form method="POST" action="{{ route('admin.aspirasi.kembalikan', $a) }}" data-konfirmasi="Kembalikan aspirasi ini ke daftar aktif?">
          @csrf
          <button class="inline-flex items-center gap-1.5 px-3.5 py-2 bg-white border border-violet-200 hover:border-violet-400 text-violet-700 rounded-xl text-xs font-bold transition-all">Kembalikan</button>
        </form>
        <form method="POST" action="{{ route('admin.aspirasi.hapus', $a) }}" data-konfirmasi="Hapus PERMANEN aspirasi ini beserta seluruh riwayat dan lampirannya? Tindakan ini tidak dapat dibatalkan." data-konfirmasi-tipe="bahaya">
          @csrf @method('DELETE')
          <button class="inline-flex items-center gap-1.5 px-3.5 py-2 bg-white border border-red-200 hover:border-red-400 hover:bg-red-50 text-red-600 rounded-xl text-xs font-bold transition-all">Hapus Permanen</button>
        </form>
        @endif
      </div>
    </li>
    @empty
    <li class="px-6 py-14 text-center">
      @if(request('cari') || request('status'))
      <div class="text-sm font-bold text-slate-600">Tidak ada aspirasi yang cocok</div>
      <p class="text-xs text-slate-400 mt-1">Coba kata kunci atau status lain, atau klik Reset untuk melihat semua arsip.</p>
      @elseif($tampilArsip)
      <div class="text-sm font-bold text-slate-600">Arsip masih kosong</div>
      <p class="text-xs text-slate-400 mt-1">Aspirasi selesai yang kamu arsipkan akan tersimpan rapi di sini.</p>
      @else
      <div class="text-sm font-bold text-slate-600">Belum ada aspirasi masuk</div>
      <p class="text-xs text-slate-400 mt-1">Aspirasi warga akan muncul di sini begitu terkirim dari aplikasi.</p>
      @endif
    </li>
    @endforelse
  </ul>
</div>
<div class="mt-5">{{ $list->links() }}</div>
@endsection
