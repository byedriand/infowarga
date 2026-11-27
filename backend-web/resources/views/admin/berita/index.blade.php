@extends('layouts.admin')
@section('judul', 'Berita Penting')
@section('konten')
<div class="flex items-center justify-between">
  <h1 class="text-2xl font-extrabold">Berita Penting</h1>
  <a href="{{ route('admin.berita.create') }}" class="bg-blue-700 text-white px-4 py-2 rounded-xl font-bold text-sm">+ Terbitkan Berita</a>
</div>
<div class="bg-white rounded-2xl border mt-5 divide-y">
  @forelse($list as $b)
  <div class="p-4 flex justify-between gap-4">
    <div>
      <div class="flex items-center gap-2">
        <span class="text-xs font-bold uppercase bg-amber-100 text-amber-800 rounded-full px-2 py-0.5">{{ $b->kategori }}</span>
        <span class="text-xs font-bold rounded-full px-2 py-0.5 {{ $b->status_verifikasi === 'terverifikasi' ? 'bg-green-100 text-green-800' : ($b->status_verifikasi === 'ditolak' ? 'bg-red-100 text-red-700' : 'bg-slate-200 text-slate-600') }}">{{ $b->status_verifikasi }}</span>
      </div>
      <div class="font-bold mt-1">{{ $b->judul }}</div>
      <p class="text-sm text-slate-600 mt-1">{{ \Illuminate\Support\Str::limit($b->deskripsi, 160) }}</p>
      <div class="text-xs text-slate-400 mt-1">{{ $b->tanggal_laporan->format('d M Y H:i') }} — {{ $b->pelapor->nama }}</div>
    </div>
    <div class="flex flex-col gap-2 shrink-0 text-sm">
      <a href="{{ route('admin.berita.edit', $b) }}" class="px-3 py-1.5 border rounded-lg font-semibold text-center">Ubah</a>
      @if(auth()->user()->isPakRt() && $b->status_verifikasi === 'menunggu')
      <form method="POST" action="{{ route('admin.berita.verifikasi', $b) }}">
        @csrf
        <input type="hidden" name="status_verifikasi" value="terverifikasi">
        <button class="w-full px-3 py-1.5 bg-green-600 text-white rounded-lg font-semibold">Verifikasi</button>
      </form>
      <form method="POST" action="{{ route('admin.berita.verifikasi', $b) }}">
        @csrf
        <input type="hidden" name="status_verifikasi" value="ditolak">
        <button class="w-full px-3 py-1.5 border border-red-300 text-red-600 rounded-lg font-semibold">Tolak</button>
      </form>
      @endif
      <form method="POST" action="{{ route('admin.berita.destroy', $b) }}" onsubmit="return confirm('Hapus berita ini?')">
        @csrf @method('DELETE')
        <button class="w-full px-3 py-1.5 border border-red-300 text-red-600 rounded-lg font-semibold">Hapus</button>
      </form>
    </div>
  </div>
  @empty
  <div class="p-6 text-slate-500 text-sm">Belum ada berita penting.</div>
  @endforelse
</div>
<div class="mt-4">{{ $list->links() }}</div>
@endsection
