@extends('layouts.admin')
@section('judul', $item ? 'Ubah Pengumuman' : 'Terbitkan Pengumuman')
@section('konten')
<h1 class="text-2xl font-extrabold">{{ $item ? 'Ubah Pengumuman' : 'Terbitkan Pengumuman' }}</h1>
<form method="POST" action="{{ $item ? route('admin.pengumuman.update', $item) : route('admin.pengumuman.store') }}" class="bg-white rounded-2xl border p-6 mt-5 max-w-2xl">
  @csrf
  @if($item) @method('PUT') @endif
  <label class="block text-sm font-semibold">Judul</label>
  <input name="judul" value="{{ old('judul', $item?->judul) }}" required class="mt-1 w-full border rounded-xl px-3 py-2">
  <label class="block mt-4 text-sm font-semibold">Isi Pengumuman</label>
  <textarea name="isi" rows="6" required class="mt-1 w-full border rounded-xl px-3 py-2">{{ old('isi', $item?->isi) }}</textarea>
  @if(!$item)<p class="text-xs text-slate-400 mt-2">Pengumuman baru otomatis mengirim notifikasi ke aplikasi warga.</p>@endif
  <div class="mt-5 flex gap-2">
    <button class="bg-blue-700 text-white px-5 py-2 rounded-xl font-bold">Simpan</button>
    <a href="{{ route('admin.pengumuman.index') }}" class="px-5 py-2 border rounded-xl font-semibold">Batal</a>
  </div>
</form>
@endsection
