@extends('layouts.admin')
@section('judul', $item ? 'Ubah Berita Penting' : 'Terbitkan Berita Penting')
@section('konten')
<h1 class="text-2xl font-extrabold">{{ $item ? 'Ubah Berita Penting' : 'Terbitkan Berita Penting' }}</h1>
<form method="POST" action="{{ $item ? route('admin.berita.update', $item) : route('admin.berita.store') }}" class="bg-white rounded-2xl border p-6 mt-5 max-w-2xl">
  @csrf
  @if($item) @method('PUT') @endif
  <label class="block text-sm font-semibold">Kategori</label>
  <select name="kategori" class="mt-1 w-full border rounded-xl px-3 py-2">
    @foreach(['duka' => 'Berita Duka', 'keamanan' => 'Keamanan', 'darurat' => 'Darurat', 'fasilitas' => 'Fasilitas', 'lainnya' => 'Lainnya'] as $val => $label)
    <option value="{{ $val }}" @selected(old('kategori', $item?->kategori) === $val)>{{ $label }}</option>
    @endforeach
  </select>
  <label class="block mt-4 text-sm font-semibold">Judul</label>
  <input name="judul" value="{{ old('judul', $item?->judul) }}" required class="mt-1 w-full border rounded-xl px-3 py-2">
  <label class="block mt-4 text-sm font-semibold">Deskripsi</label>
  <textarea name="deskripsi" rows="6" required class="mt-1 w-full border rounded-xl px-3 py-2">{{ old('deskripsi', $item?->deskripsi) }}</textarea>
  @if(!$item && !auth()->user()->isPakRt())
  <p class="text-xs text-slate-400 mt-2">Berita dari Sekretaris berstatus menunggu sampai diverifikasi Pak RT, lalu terkirim ke warga.</p>
  @endif
  <div class="mt-5 flex gap-2">
    <button class="bg-blue-700 text-white px-5 py-2 rounded-xl font-bold">Simpan</button>
    <a href="{{ route('admin.berita.index') }}" class="px-5 py-2 border rounded-xl font-semibold">Batal</a>
  </div>
</form>
@endsection
