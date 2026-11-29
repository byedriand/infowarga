@extends('layouts.admin')
@section('judul', $item ? 'Ubah Berita Penting' : 'Terbitkan Berita Penting')
@section('konten')
<div class="muncul">
  <a href="{{ route('admin.berita.index') }}" class="inline-flex items-center gap-1.5 text-sm font-bold text-blue-700 hover:text-blue-900 transition-colors">
    <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10.5 19.5L3 12l7.5-7.5M3 12h18"/></svg>
    Kembali ke daftar
  </a>
  <h2 class="mt-3 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">{{ $item ? 'Ubah Berita Penting' : 'Terbitkan Berita Penting' }}</h2>
  <p class="mt-1 text-sm text-slate-500 font-medium">{{ $item ? 'Perbarui isi berita di bawah ini.' : 'Berita penting sampai ke warga setelah terverifikasi.' }}</p>
</div>

<form method="POST" action="{{ $item ? route('admin.berita.update', $item) : route('admin.berita.store') }}" class="muncul kartu p-6 lg:p-7 mt-6 max-w-2xl" style="animation-delay:100ms">
  @csrf
  @if($item) @method('PUT') @endif

  @if($errors->any())
  <div class="mb-5 bg-red-50 border border-red-200 text-red-700 rounded-2xl px-4 py-3.5 text-sm font-medium">
    <div class="font-bold mb-1">Periksa lagi isian berikut:</div>
    <ul class="list-disc list-inside space-y-0.5">
      @foreach($errors->all() as $e)<li>{{ $e }}</li>@endforeach
    </ul>
  </div>
  @endif

  <label class="block text-sm font-bold text-slate-700">Kategori</label>
  <select name="kategori" class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium focus:outline-none focus:ring-4 focus:ring-rose-100 focus:border-rose-400 transition bg-white">
    @foreach(['duka' => 'Berita Duka', 'keamanan' => 'Keamanan', 'darurat' => 'Darurat', 'fasilitas' => 'Fasilitas', 'lainnya' => 'Lainnya'] as $val => $label)
    <option value="{{ $val }}" @selected(old('kategori', $item?->kategori) === $val)>{{ $label }}</option>
    @endforeach
  </select>

  <label class="block mt-5 text-sm font-bold text-slate-700">Judul</label>
  <input name="judul" value="{{ old('judul', $item?->judul) }}" required placeholder="Mis. Waspada Pencurian Kendaraan" class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium placeholder-slate-400 focus:outline-none focus:ring-4 focus:ring-rose-100 focus:border-rose-400 transition">

  <label class="block mt-5 text-sm font-bold text-slate-700">Deskripsi</label>
  <textarea name="deskripsi" rows="6" required placeholder="Tulis rincian berita penting untuk warga..." class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium placeholder-slate-400 focus:outline-none focus:ring-4 focus:ring-rose-100 focus:border-rose-400 transition">{{ old('deskripsi', $item?->deskripsi) }}</textarea>

  @if(!$item && !auth()->user()->isPakRt())
  <div class="mt-4 flex items-start gap-2.5 bg-amber-50 border border-amber-200 text-amber-800 rounded-2xl px-4 py-3 text-xs font-medium leading-relaxed">
    <svg class="w-4 h-4 shrink-0 mt-px text-amber-500" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 6v6h4.5m4.5 0a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
    <span>Berita dari Sekretaris berstatus menunggu sampai diverifikasi Pak RT, lalu terkirim ke warga.</span>
  </div>
  @endif

  <div class="mt-6 flex flex-wrap gap-2.5">
    <button class="inline-flex items-center gap-2 bg-gradient-to-r from-rose-600 to-red-500 hover:from-rose-700 hover:to-red-600 text-white px-6 py-2.5 rounded-xl font-bold text-sm shadow-lg shadow-rose-600/25 transition-all hover:-translate-y-0.5">
      <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
      Simpan
    </button>
    <a href="{{ route('admin.berita.index') }}" class="px-6 py-2.5 bg-white border border-slate-300 hover:border-slate-400 rounded-xl font-bold text-sm text-slate-600 transition-all">Batal</a>
  </div>
</form>
@endsection
