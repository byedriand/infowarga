@extends('layouts.admin')
@section('judul', 'Pengumuman')
@section('konten')
<div class="flex items-center justify-between">
  <h1 class="text-2xl font-extrabold">Pengumuman</h1>
  <a href="{{ route('admin.pengumuman.create') }}" class="bg-blue-700 text-white px-4 py-2 rounded-xl font-bold text-sm">+ Terbitkan Pengumuman</a>
</div>
<div class="bg-white rounded-2xl border mt-5 divide-y">
  @forelse($list as $p)
  <div class="p-4 flex justify-between gap-4">
    <div>
      <div class="font-bold">{{ $p->judul }}</div>
      <p class="text-sm text-slate-600 mt-1">{{ \Illuminate\Support\Str::limit($p->isi, 160) }}</p>
      <div class="text-xs text-slate-400 mt-1">{{ $p->tanggal_terbit->format('d M Y H:i') }} — {{ $p->penerbit->nama }} ({{ $p->penerbit->peran === 'pak_rt' ? 'Pak RT' : 'Sekretaris' }})</div>
    </div>
    <div class="flex gap-2 shrink-0 h-fit text-sm">
      <a href="{{ route('admin.pengumuman.edit', $p) }}" class="px-3 py-1.5 border rounded-lg font-semibold">Ubah</a>
      <form method="POST" action="{{ route('admin.pengumuman.destroy', $p) }}" onsubmit="return confirm('Hapus pengumuman ini?')">
        @csrf @method('DELETE')
        <button class="px-3 py-1.5 border border-red-300 text-red-600 rounded-lg font-semibold">Hapus</button>
      </form>
    </div>
  </div>
  @empty
  <div class="p-6 text-slate-500 text-sm">Belum ada pengumuman.</div>
  @endforelse
</div>
<div class="mt-4">{{ $list->links() }}</div>
@endsection
