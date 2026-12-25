@extends('layouts.admin')
@section('judul', 'Ubah Data Pengurus RT')
@section('konten')
<div class="muncul">
  <a href="{{ route('admin.pengurus.index') }}" class="inline-flex items-center gap-1.5 text-sm font-bold text-blue-700 hover:text-blue-900 transition-colors">
    <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10.5 19.5L3 12l7.5-7.5M3 12h18"/></svg>
    Kembali ke daftar
  </a>
  <h2 class="mt-3 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">Ubah Data Pengurus RT</h2>
  <p class="mt-1 text-sm text-slate-500 font-medium">Betulkan data pengurus yang tidak sesuai. Perubahan tercatat di riwayat aktivitas.</p>
</div>

<form method="POST" action="{{ route('admin.pengurus.update', $item) }}" data-konfirmasi="Simpan perubahan data pengurus ini? Pastikan nama, Gmail, dan nomor HP sudah benar." class="muncul kartu p-6 lg:p-7 mt-6 max-w-2xl" style="animation-delay:100ms">
  @csrf
  @method('PUT')

  @if($errors->any())
  <div class="mb-5 bg-red-50 border border-red-200 text-red-700 rounded-2xl px-4 py-3.5 text-sm font-medium">
    <div class="font-bold mb-1">Periksa lagi isian berikut:</div>
    <ul class="list-disc list-inside space-y-0.5">
      @foreach($errors->all() as $e)<li>{{ $e }}</li>@endforeach
    </ul>
  </div>
  @endif

  <div class="flex items-center gap-3.5 bg-slate-50 border border-slate-100 rounded-2xl px-4 py-3.5">
    <span class="w-11 h-11 rounded-full bg-gradient-to-br from-sky-400 to-blue-700 text-white flex items-center justify-center font-extrabold shrink-0">{{ strtoupper(substr($item->nama, 0, 1)) }}</span>
    <div>
      <div class="font-bold text-slate-800 leading-tight">{{ $item->nama }}</div>
      <div class="text-xs text-slate-400 font-medium">Peran: Pengurus RT</div>
    </div>
  </div>

  <label class="block mt-5 text-sm font-bold text-slate-700">Nama Lengkap</label>
  <input name="nama" value="{{ old('nama', $item->nama) }}" required class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium placeholder-slate-400 focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition">

  <label class="block mt-5 text-sm font-bold text-slate-700">Gmail Aktif</label>
  <input type="email" name="email" value="{{ old('email', $item->email) }}" required class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium placeholder-slate-400 focus:outline-none focus:ring-4 focus:ring-blue-100 focus:ring-blue-100 focus:border-blue-500 transition">
  <p class="text-[11px] text-slate-400 font-medium mt-1.5">Gmail ini dipakai pengurus untuk masuk ke dashboard — pastikan tidak salah ketik.</p>

  <label class="block mt-5 text-sm font-bold text-slate-700">Nomor HP</label>
  <input name="nomor_hp" value="{{ old('nomor_hp', $item->nomor_hp) }}" placeholder="Mis. 0812xxxxxxx" class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium placeholder-slate-400 focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition">

  <div class="mt-6 flex flex-wrap gap-2.5">
    <button class="inline-flex items-center gap-2 bg-gradient-to-r from-blue-700 to-sky-500 hover:from-blue-800 hover:to-sky-600 text-white px-6 py-2.5 rounded-xl font-bold text-sm shadow-lg shadow-blue-600/25 transition-all hover:-translate-y-0.5">
      <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
      Simpan Perubahan
    </button>
    <a href="{{ route('admin.pengurus.index') }}" class="px-6 py-2.5 bg-white border border-slate-300 hover:border-slate-400 rounded-xl font-bold text-sm text-slate-600 transition-all">Batal</a>
  </div>
</form>
@endsection
