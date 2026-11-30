@extends('layouts.admin')
@section('judul', 'Pengumuman')
@section('konten')
<div class="muncul flex flex-wrap items-end gap-4">
  <div>
    <div class="inline-flex items-center gap-2 text-[11px] font-extrabold tracking-[0.14em] uppercase text-sky-700 bg-sky-100/80 border border-sky-200 rounded-full px-3 py-1">
      <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10.34 15.84c-.688-.06-1.386-.09-2.09-.09H7.5a4.5 4.5 0 110-9h.75c.704 0 1.402-.03 2.09-.09m0 9.18c.253.962.584 1.892.985 2.783.247.55.06 1.21-.463 1.511l-.657.38c-.551.318-1.26.117-1.527-.461a20.845 20.845 0 01-1.44-4.282m3.102.069a18.03 18.03 0 01-.59-4.59c0-1.586.205-3.124.59-4.59m0 9.18a23.848 23.848 0 018.835 2.535M10.34 6.66a23.847 23.847 0 008.835-2.535m0 0A23.74 23.74 0 0018.795 3m.38 1.125a23.91 23.91 0 011.014 5.395m-1.014 8.855c-.118.38-.245.754-.38 1.125m.38-1.125a23.91 23.91 0 001.014-5.395m0-3.46c.495.413.811 1.035.811 1.73 0 .695-.316 1.317-.811 1.73m0-3.46a24.347 24.347 0 010 3.46"/></svg>
      Pengumuman
    </div>
    <h2 class="mt-2.5 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">Pengumuman</h2>
    <p class="mt-1 text-sm text-slate-500 font-medium">Informasi resmi RT yang terkirim ke semua warga lewat aplikasi.</p>
  </div>
  <a href="{{ route('admin.pengumuman.create') }}" class="muncul ml-auto inline-flex items-center gap-2 bg-gradient-to-r from-blue-700 to-sky-500 hover:from-blue-800 hover:to-sky-600 text-white text-sm font-bold rounded-xl px-4 py-2.5 shadow-lg shadow-blue-600/25 transition-all hover:-translate-y-0.5" style="animation-delay:80ms">
    <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15"/></svg>
    Terbitkan Pengumuman
  </a>
</div>

<form method="GET" class="muncul mt-6 flex flex-wrap items-center gap-2.5" style="animation-delay:120ms">
  <div class="relative flex-1 min-w-[220px] max-w-md">
    <svg class="w-5 h-5 absolute left-3.5 top-1/2 -translate-y-1/2 text-slate-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-5.197-5.197m0 0A7.5 7.5 0 105.196 5.196a7.5 7.5 0 0010.607 10.607z"/></svg>
    <input name="cari" value="{{ request('cari') }}" placeholder="Cari di arsip pengumuman..." class="w-full bg-white border border-slate-200 rounded-xl pl-11 pr-4 py-2.5 text-sm font-medium placeholder-slate-400 shadow-sm focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition">
  </div>
  <button class="px-5 py-2.5 bg-blue-700 hover:bg-blue-800 text-white rounded-xl font-bold text-sm shadow-md shadow-blue-600/20 transition-all">Cari</button>
  @if(request('cari'))
  <a href="{{ route('admin.pengumuman.index') }}" class="px-4 py-2.5 bg-white border border-slate-300 hover:border-slate-400 rounded-xl font-bold text-sm text-slate-600 transition-all">Reset</a>
  @endif
  <span class="ml-auto text-xs text-slate-400 font-semibold">{{ $list->total() }} pengumuman tersimpan di arsip — halaman {{ $list->currentPage() }} dari {{ $list->lastPage() }}</span>
</form>

<div class="kartu mt-4 overflow-hidden">
  <ul class="divide-y divide-slate-100">
    @forelse($list as $p)
    <li class="muncul p-5 lg:px-6 flex flex-wrap items-start gap-4 hover:bg-blue-50/50 transition-colors" style="animation-delay:{{ 100 + $loop->index * 70 }}ms">
      <span class="w-11 h-11 rounded-2xl bg-gradient-to-br from-cyan-400 to-sky-600 text-white flex items-center justify-center shadow-lg shadow-sky-500/25 shrink-0">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10.34 15.84c-.688-.06-1.386-.09-2.09-.09H7.5a4.5 4.5 0 110-9h.75c.704 0 1.402-.03 2.09-.09m0 9.18c.253.962.584 1.892.985 2.783.247.55.06 1.21-.463 1.511l-.657.38c-.551.318-1.26.117-1.527-.461a20.845 20.845 0 01-1.44-4.282m3.102.069a18.03 18.03 0 01-.59-4.59c0-1.586.205-3.124.59-4.59m0 9.18a23.848 23.848 0 018.835 2.535M10.34 6.66a23.847 23.847 0 008.835-2.535m0 0A23.74 23.74 0 0018.795 3m.38 1.125a23.91 23.91 0 011.014 5.395m-1.014 8.855c-.118.38-.245.754-.38 1.125m.38-1.125a23.91 23.91 0 001.014-5.395m0-3.46c.495.413.811 1.035.811 1.73 0 .695-.316 1.317-.811 1.73m0-3.46a24.347 24.347 0 010 3.46"/></svg>
      </span>
      @if($p->gambar_url && $p->lampiran_gambar)
      <img src="{{ $p->gambar_url }}" alt="Foto lampiran {{ $p->judul }}" class="w-14 h-14 rounded-2xl object-cover border border-slate-200 shrink-0">
      @elseif($p->gambar_url)
      <span class="w-14 h-14 rounded-2xl bg-blue-100 text-blue-700 flex items-center justify-center shrink-0" title="{{ $p->lampiran_nama }}"><svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="1.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z"/></svg></span>
      @endif
      <div class="min-w-0 flex-1">
        <div class="font-bold text-slate-800">{{ $p->judul }}</div>
        <p class="text-sm text-slate-500 font-medium mt-1 leading-relaxed">{{ \Illuminate\Support\Str::limit($p->isi, 160) }}</p>
        <div class="flex flex-wrap items-center gap-x-2 gap-y-1 mt-2 text-[11px] text-slate-400 font-medium">
          <span>{{ $p->tanggal_terbit->format('d M Y H:i') }}</span>
          <span class="w-0.5 h-0.5 rounded-full bg-slate-300"></span>
          <span>{{ $p->penerbit->nama }}</span>
          <span class="inline-flex text-[10px] font-bold rounded-full px-2 py-0.5 {{ $p->penerbit->peran === 'pak_rt' ? 'bg-blue-100 text-blue-700' : 'bg-cyan-100 text-cyan-700' }}">{{ $p->penerbit->peran === 'pak_rt' ? 'Pak RT' : 'Sekretaris' }}</span>
        </div>
      </div>
      <div class="flex gap-2 shrink-0 text-sm">
        <a href="{{ route('admin.pengumuman.edit', $p) }}" class="px-3.5 py-2 bg-white border border-slate-300 hover:border-blue-400 hover:text-blue-700 rounded-xl font-bold transition-all">Ubah</a>
        <form method="POST" action="{{ route('admin.pengumuman.destroy', $p) }}" data-konfirmasi="Pengumuman ini akan dihapus permanen dari arsip dan aplikasi warga. Tindakan ini tidak dapat dibatalkan." data-konfirmasi-tipe="bahaya">
          @csrf @method('DELETE')
          <button class="px-3.5 py-2 bg-white border border-red-200 text-red-600 hover:bg-red-600 hover:text-white rounded-xl font-bold transition-all">Hapus</button>
        </form>
      </div>
    </li>
    @empty
    <li class="px-6 py-14 text-center">
      @if(request('cari'))
      <div class="text-sm font-bold text-slate-600">Tidak ditemukan untuk "{{ request('cari') }}"</div>
      <p class="text-xs text-slate-400 mt-1">Coba kata kunci lain, atau klik Reset untuk melihat semua arsip.</p>
      @else
      <div class="text-sm font-bold text-slate-600">Belum ada pengumuman</div>
      <p class="text-xs text-slate-400 mt-1">Klik "Terbitkan Pengumuman" untuk membuat pengumuman pertama.</p>
      @endif
    </li>
    @endforelse
  </ul>
</div>
<div class="mt-5">{{ $list->links() }}</div>
@endsection
