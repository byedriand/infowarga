@extends('layouts.admin')
@section('judul', 'Data Warga')
@section('konten')
<div class="muncul">
  <div class="inline-flex items-center gap-2 text-[11px] font-extrabold tracking-[0.14em] uppercase text-blue-700 bg-blue-100/80 border border-blue-200 rounded-full px-3 py-1">
    <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15 19.128a9.38 9.38 0 002.625.372 9.337 9.337 0 004.121-.952 4.125 4.125 0 00-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 018.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0111.964-3.07M12 6.375a3.375 3.375 0 11-6.75 0 3.375 3.375 0 016.75 0zm8.25 2.25a2.625 2.625 0 11-5.25 0 2.625 2.625 0 015.25 0z"/></svg>
    Data Warga
  </div>
  <h2 class="mt-2.5 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">Data Warga</h2>
  <p class="mt-1 text-sm text-slate-500 font-medium">Warga terdaftar di lingkungan RT ini. Verifikasi pendaftaran baru agar akun warga aktif penuh.</p>
</div>

@if(session('sandi_sementara'))
<div class="kartu mt-6 p-5 border-2 border-emerald-200 bg-emerald-50/70">
  <p class="text-sm font-extrabold text-emerald-900">Kata sandi sementara — tampil satu kali, segera sampaikan ke {{ session('sandi_sementara.nama') }}</p>
  <p class="mt-2 text-sm text-emerald-900">Email: <span class="font-bold">{{ session('sandi_sementara.email') }}</span></p>
  <p class="text-sm text-emerald-900">Kata sandi sementara: <span class="font-mono font-extrabold text-base">{{ session('sandi_sementara.sandi') }}</span></p>
</div>
@endif

<div class="kartu mt-6 overflow-hidden">
  <div class="overflow-x-auto">
    <table class="w-full text-sm min-w-[720px]">
      <thead>
        <tr class="bg-gradient-to-r from-blue-800 to-blue-600 text-white text-left">
          <th class="px-5 py-3.5 font-bold">Nama</th>
          <th class="px-5 py-3.5 font-bold">Email</th>
          <th class="px-5 py-3.5 font-bold">No. Rumah</th>
          <th class="px-5 py-3.5 font-bold">No. HP</th>
          <th class="px-5 py-3.5 font-bold">Status</th>
          <th class="px-5 py-3.5"></th>
        </tr>
      </thead>
      <tbody class="divide-y divide-slate-100">
        @forelse($list as $w)
        <tr class="muncul hover:bg-blue-50/50 transition-colors" style="animation-delay:{{ 80 + $loop->index * 60 }}ms">
          <td class="px-5 py-3.5">
            <span class="flex items-center gap-3">
              @if($w->foto)<img src="{{ $w->foto_url }}" alt="Foto {{ $w->nama }}" class="w-9 h-9 rounded-full object-cover ring-2 ring-sky-100 shrink-0">@else<span class="w-9 h-9 rounded-full bg-gradient-to-br from-sky-400 to-blue-700 text-white flex items-center justify-center text-xs font-extrabold shrink-0">{{ strtoupper(substr($w->nama, 0, 1)) }}</span>@endif
              <span class="font-bold text-slate-700">{{ $w->nama }}</span>
            </span>
          </td>
          <td class="px-5 py-3.5 text-slate-500 font-medium">{{ $w->email }}</td>
          <td class="px-5 py-3.5 text-slate-500 font-medium">{{ $w->nomor_rumah ?? '-' }}</td>
          <td class="px-5 py-3.5 text-slate-500 font-medium">{{ $w->nomor_hp ?? '-' }}</td>
          <td class="px-5 py-3.5">
            @if($w->terverifikasi)
            <span class="inline-flex items-center gap-1 text-[11px] font-bold rounded-full px-2.5 py-1 bg-emerald-100 text-emerald-800 ring-1 ring-emerald-200">
              <svg class="w-3 h-3" fill="none" stroke="currentColor" stroke-width="2.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
              Terverifikasi
            </span>
            @else
            <span class="inline-flex items-center gap-1 text-[11px] font-bold rounded-full px-2.5 py-1 bg-amber-100 text-amber-800 ring-1 ring-amber-200">
              <svg class="w-3 h-3" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 6v6h4.5m4.5 0a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
              Belum Terverifikasi
            </span>
            @endif
          </td>
          <td class="px-5 py-3.5 text-right">
            @if(auth()->user()->isPakRt())
            <div class="flex items-center justify-end gap-2">
              <a href="{{ route('admin.warga.edit', $w) }}" class="px-3.5 py-1.5 bg-white border border-slate-300 hover:border-blue-400 hover:text-blue-700 rounded-lg text-xs font-bold transition-all">Ubah Data</a>
              <form method="POST" action="{{ route('admin.warga.verifikasi', $w) }}" data-konfirmasi="{{ $w->terverifikasi ? 'Batalkan verifikasi warga ini? Status akunnya kembali menjadi belum terverifikasi.' : 'Verifikasi warga ini? Akun warga menjadi aktif penuh dan dapat memakai semua fitur aplikasi.' }}">
                @csrf
                @if($w->terverifikasi)
                <button class="px-3.5 py-1.5 bg-white border border-slate-300 hover:border-red-300 hover:text-red-600 rounded-lg text-xs font-bold transition-all">Batalkan</button>
                @else
                <button class="px-3.5 py-1.5 bg-gradient-to-r from-blue-700 to-sky-500 hover:from-blue-800 hover:to-sky-600 text-white rounded-lg text-xs font-bold shadow-md shadow-blue-600/25 transition-all">Verifikasi</button>
                @endif
              </form>
              <form method="POST" action="{{ route('admin.warga.reset-sandi', $w) }}" data-konfirmasi="Atur ulang kata sandi {{ $w->nama }}? Kata sandi lamanya berhenti berlaku dan sandi sementara baru ditampilkan satu kali.">
                @csrf
                <button class="px-3.5 py-1.5 bg-white border border-slate-300 hover:border-amber-400 hover:text-amber-700 rounded-lg text-xs font-bold transition-all">Reset Sandi</button>
              </form>
              <form method="POST" action="{{ route('admin.warga.destroy', $w) }}" data-konfirmasi="Hapus akun {{ $w->nama }} ({{ $w->email }})? Akun, aspirasi, dan notifikasinya terhapus permanen dan tidak bisa dikembalikan." data-konfirmasi-tipe="bahaya">
                @csrf @method('DELETE')
                <button class="px-3.5 py-1.5 bg-white border border-red-200 text-red-600 hover:bg-red-50 hover:border-red-400 rounded-lg text-xs font-bold transition-all">Hapus</button>
              </form>
            </div>
            @endif
          </td>
        </tr>
        @empty
        <tr><td colspan="6" class="px-5 py-12 text-center">
          <div class="text-sm font-bold text-slate-600">Belum ada warga terdaftar</div>
          <p class="text-xs text-slate-400 mt-1">Warga yang mendaftar lewat aplikasi akan muncul di sini.</p>
        </td></tr>
        @endforelse
      </tbody>
    </table>
  </div>
</div>
<div class="mt-5">{{ $list->links() }}</div>
@endsection
