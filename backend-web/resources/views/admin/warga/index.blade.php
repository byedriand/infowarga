@extends('layouts.admin')
@section('judul', 'Data Warga')
@section('konten')
<h1 class="text-2xl font-extrabold">Data Warga</h1>
<div class="bg-white rounded-2xl border mt-5 overflow-hidden">
  <table class="w-full text-sm">
    <thead class="bg-slate-50 text-left">
      <tr><th class="px-4 py-3">Nama</th><th class="px-4 py-3">Email</th><th class="px-4 py-3">No. Rumah</th><th class="px-4 py-3">No. HP</th><th class="px-4 py-3">Status</th><th class="px-4 py-3"></th></tr>
    </thead>
    <tbody class="divide-y">
      @forelse($list as $w)
      <tr>
        <td class="px-4 py-3 font-semibold">{{ $w->nama }}</td>
        <td class="px-4 py-3">{{ $w->email }}</td>
        <td class="px-4 py-3">{{ $w->nomor_rumah ?? '-' }}</td>
        <td class="px-4 py-3">{{ $w->nomor_hp ?? '-' }}</td>
        <td class="px-4 py-3">
          <span class="text-xs font-bold rounded-full px-2 py-0.5 {{ $w->terverifikasi ? 'bg-green-100 text-green-800' : 'bg-slate-200 text-slate-600' }}">{{ $w->terverifikasi ? 'Terverifikasi' : 'Belum' }}</span>
        </td>
        <td class="px-4 py-3 text-right">
          @if(auth()->user()->isPakRt())
          <form method="POST" action="{{ route('admin.warga.verifikasi', $w) }}">
            @csrf
            <button class="px-3 py-1.5 border rounded-lg font-semibold">{{ $w->terverifikasi ? 'Batalkan' : 'Verifikasi' }}</button>
          </form>
          @endif
        </td>
      </tr>
      @empty
      <tr><td colspan="6" class="px-4 py-6 text-slate-500">Belum ada warga terdaftar.</td></tr>
      @endforelse
    </tbody>
  </table>
</div>
<div class="mt-4">{{ $list->links() }}</div>
@endsection
