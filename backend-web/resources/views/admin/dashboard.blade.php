@extends('layouts.admin')
@section('judul', 'Dashboard')
@section('konten')
<h1 class="text-2xl font-extrabold">Ringkasan {{ $user->rt->label() }}</h1>
<div class="grid grid-cols-2 lg:grid-cols-5 gap-4 mt-5">
  @foreach([
    ['Warga Terdaftar', $statistik['warga']],
    ['Pengumuman', $statistik['pengumuman']],
    ['Berita Penting', $statistik['berita']],
    ['Aspirasi Masuk', $statistik['aspirasi_masuk']],
    ['Aspirasi Menunggu', $statistik['aspirasi_menunggu']],
  ] as [$label, $nilai])
  <div class="bg-white rounded-2xl border p-4">
    <div class="text-3xl font-extrabold text-blue-800">{{ $nilai }}</div>
    <div class="text-sm text-slate-500">{{ $label }}</div>
  </div>
  @endforeach
</div>

<div class="grid lg:grid-cols-2 gap-6 mt-6">
  <div class="bg-white rounded-2xl border p-5">
    <h2 class="font-bold">Aspirasi Terbaru</h2>
    <ul class="mt-3 space-y-3 text-sm">
      @forelse($aspirasiTerbaru as $a)
      <li class="flex justify-between gap-3 border-b pb-2">
        <span>
          @if($user->isPakRt())
            <a class="font-semibold text-blue-700 hover:underline" href="{{ route('admin.aspirasi.show', $a) }}">{{ $a->judul }}</a>
          @else
            <span class="font-semibold">{{ $a->judul }}</span>
            <span class="block text-xs text-slate-400">Isi aspirasi terkunci — hanya Pak RT yang dapat melihat.</span>
          @endif
          <span class="block text-xs text-slate-500">{{ $a->pengirim->nama }} — {{ $a->created_at->format('d M Y H:i') }}</span>
        </span>
        <span class="shrink-0 text-xs font-bold bg-blue-100 text-blue-800 rounded-full px-2 py-1 h-fit">{{ $a->labelStatus() }}</span>
      </li>
      @empty
      <li class="text-slate-500">Belum ada aspirasi.</li>
      @endforelse
    </ul>
  </div>
  <div class="bg-white rounded-2xl border p-5">
    <h2 class="font-bold">Riwayat Aktivitas</h2>
    <ul class="mt-3 space-y-2 text-sm">
      @forelse($aktivitas as $log)
      <li class="border-b pb-2">
        <span class="font-semibold">{{ $log->aktivitas }}</span>
        @if($log->keterangan)<span class="text-slate-600">— {{ $log->keterangan }}</span>@endif
        <span class="block text-xs text-slate-400">{{ $log->pengguna?->nama ?? 'Sistem' }} — {{ $log->created_at->format('d M Y H:i') }}</span>
      </li>
      @empty
      <li class="text-slate-500">Belum ada aktivitas.</li>
      @endforelse
    </ul>
  </div>
</div>
@endsection
