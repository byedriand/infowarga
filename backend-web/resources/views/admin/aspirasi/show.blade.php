@extends('layouts.admin')
@section('judul', 'Detail Aspirasi')
@section('konten')
<a href="{{ route('admin.aspirasi.index') }}" class="text-sm text-blue-700 font-semibold">&larr; Kembali ke daftar</a>
<div class="grid lg:grid-cols-3 gap-6 mt-4">
  <div class="lg:col-span-2 bg-white rounded-2xl border p-6">
    <div class="flex items-center gap-2">
      <span class="text-xs font-bold uppercase bg-blue-100 text-blue-800 rounded-full px-2 py-0.5">{{ $aspirasi->kategori }}</span>
      <span class="text-xs font-bold bg-slate-200 rounded-full px-2 py-0.5">{{ $aspirasi->labelStatus() }}</span>
    </div>
    <h1 class="text-2xl font-extrabold mt-2">{{ $aspirasi->judul }}</h1>
    <p class="text-sm text-slate-500">{{ $aspirasi->pengirim->nama }} — {{ $aspirasi->pengirim->nomor_rumah }} — {{ $aspirasi->created_at->format('d M Y H:i') }}</p>
    <p class="mt-4 whitespace-pre-line">{{ $aspirasi->isi }}</p>
    <h2 class="font-bold mt-8">Riwayat Status</h2>
    <ol class="mt-3 space-y-3">
      @foreach($aspirasi->riwayatStatus as $r)
      <li class="flex gap-3 text-sm">
        <span class="mt-1 w-3 h-3 rounded-full bg-blue-600 shrink-0"></span>
        <span>
          <b>{{ \App\Models\Aspirasi::STATUS_ALUR[$r->status] ?? $r->status }}</b>
          <span class="text-slate-400">— {{ $r->created_at->format('d M Y H:i') }} oleh {{ $r->pengubah?->nama ?? 'Sistem' }}</span>
          @if($r->catatan)<span class="block text-slate-600">{{ $r->catatan }}</span>@endif
        </span>
      </li>
      @endforeach
    </ol>
  </div>
  <form method="POST" action="{{ route('admin.aspirasi.status', $aspirasi) }}" class="bg-white rounded-2xl border p-6 h-fit">
    @csrf
    <h2 class="font-bold">Ubah Status</h2>
    <label class="block mt-3 text-sm font-semibold">Status baru</label>
    <select name="status" class="mt-1 w-full border rounded-xl px-3 py-2">
      @foreach(\App\Models\Aspirasi::STATUS_ALUR as $val => $label)
      <option value="{{ $val }}" @selected($aspirasi->status === $val)>{{ $label }}</option>
      @endforeach
    </select>
    <label class="block mt-3 text-sm font-semibold">Catatan (opsional)</label>
    <textarea name="catatan" rows="3" class="mt-1 w-full border rounded-xl px-3 py-2" placeholder="Mis. sudah diteruskan ke petugas kebersihan"></textarea>
    <button class="mt-4 w-full bg-blue-700 text-white font-bold rounded-xl py-2.5">Simpan Status</button>
    <p class="text-xs text-slate-400 mt-2">Warga menerima notifikasi di aplikasi setiap status berubah.</p>
  </form>
</div>
@endsection
