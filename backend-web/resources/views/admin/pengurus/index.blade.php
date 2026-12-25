@extends('layouts.admin')
@section('judul', 'Kelola Pengurus')
@section('konten')
<div class="muncul">
  <div class="inline-flex items-center gap-2 text-[11px] font-extrabold tracking-[0.14em] uppercase text-blue-700 bg-blue-100/80 border border-blue-200 rounded-full px-3 py-1">
    Kelola Pengurus
  </div>
  <h2 class="mt-2.5 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">Kelola Pengurus</h2>
  <p class="mt-1 text-sm text-slate-500 font-medium">Akun Pak RT &amp; Pengurus RT. Email memakai Gmail aktif milik pengurus sendiri; kata sandi Info Warga dibuatkan sementara, lalu diganti sendiri lewat Ubah Profil.</p>
</div>

@if(session('sandi_sementara'))
<div class="kartu mt-6 p-5 border-2 border-emerald-200 bg-emerald-50/70">
  <p class="text-sm font-extrabold text-emerald-900">Kata sandi sementara — tampil satu kali, segera sampaikan ke {{ session('sandi_sementara.nama') }}</p>
  <p class="mt-2 text-sm text-emerald-900">Email: <span class="font-bold">{{ session('sandi_sementara.email') }}</span></p>
  <p class="text-sm text-emerald-900">Kata sandi sementara: <span class="font-mono font-extrabold text-base">{{ session('sandi_sementara.sandi') }}</span></p>
  <p class="mt-2 text-xs text-emerald-700 font-medium">Minta pengurus segera menggantinya lewat menu Ubah Profil setelah masuk pertama kali.</p>
</div>
@endif

<div class="kartu mt-6 overflow-hidden">
  <div class="overflow-x-auto">
    <table class="w-full text-sm min-w-[640px]">
      <thead>
        <tr class="bg-gradient-to-r from-blue-800 to-blue-600 text-white text-left">
          <th class="px-5 py-3.5 font-bold">Nama</th>
          <th class="px-5 py-3.5 font-bold">Email (Gmail aktif)</th>
          <th class="px-5 py-3.5 font-bold">Peran</th>
          <th class="px-5 py-3.5"></th>
        </tr>
      </thead>
      <tbody class="divide-y divide-slate-100">
        @foreach($list as $p)
        <tr class="hover:bg-blue-50/50 transition-colors">
          <td class="px-5 py-3.5">
            <span class="flex items-center gap-3">
              @if($p->foto)<img src="{{ $p->foto_url }}" alt="Foto {{ $p->nama }}" class="w-9 h-9 rounded-full object-cover ring-2 ring-sky-100 shrink-0">@else<span class="w-9 h-9 rounded-full bg-gradient-to-br from-sky-400 to-blue-700 text-white flex items-center justify-center text-xs font-extrabold shrink-0">{{ strtoupper(substr($p->nama, 0, 1)) }}</span>@endif
              <span class="font-bold text-slate-700">{{ $p->nama }}</span>
            </span>
          </td>
          <td class="px-5 py-3.5 text-slate-500 font-medium">{{ $p->email }}</td>
          <td class="px-5 py-3.5">
            @if($p->isPakRt())
            <span class="inline-flex text-[11px] font-bold rounded-full px-2.5 py-1 bg-blue-100 text-blue-800 ring-1 ring-blue-200">Pak RT — Admin Utama</span>
            @else
            <span class="inline-flex text-[11px] font-bold rounded-full px-2.5 py-1 bg-cyan-100 text-cyan-800 ring-1 ring-cyan-200">Pengurus RT</span>
            @endif
          </td>
          <td class="px-5 py-3.5 text-right">
            @if($p->isSekretaris())
            <div class="flex items-center justify-end gap-2">
              <a href="{{ route('admin.pengurus.edit', $p) }}" class="text-xs font-bold text-slate-600 bg-white border border-slate-300 rounded-full px-3.5 py-2 hover:border-blue-400 hover:text-blue-700 transition-colors">Ubah Data</a>
              <form method="POST" action="{{ route('admin.pengurus.reset-sandi', $p) }}" data-konfirmasi="Atur ulang kata sandi {{ $p->nama }}? Kata sandi lamanya berhenti berlaku dan sandi sementara baru ditampilkan satu kali.">
                @csrf
                <button class="text-xs font-bold text-blue-700 bg-blue-50 border border-blue-200 rounded-full px-3.5 py-2 hover:bg-blue-100 transition-colors">Atur Ulang Sandi</button>
              </form>
              <form method="POST" action="{{ route('admin.pengurus.destroy', $p) }}" data-konfirmasi="Hapus akun Pengurus RT {{ $p->nama }} ({{ $p->email }})? Akun beserta pengumuman dan berita yang pernah ia terbitkan terhapus permanen." data-konfirmasi-tipe="bahaya">
                @csrf @method('DELETE')
                <button class="text-xs font-bold text-red-600 bg-white border border-red-200 rounded-full px-3.5 py-2 hover:bg-red-50 hover:border-red-400 transition-colors">Hapus</button>
              </form>
            </div>
            @endif
          </td>
        </tr>
        @endforeach
      </tbody>
    </table>
  </div>
</div>

<div class="kartu mt-6 p-5">
  <h3 class="text-base font-extrabold text-slate-900">Tambah Pengurus RT</h3>
  <p class="mt-1 text-xs text-slate-500 font-medium">Isi nama dan Gmail aktif milik sekretaris. Kata sandi sementara dibuatkan otomatis dan ditampilkan satu kali untuk disampaikan ke yang bersangkutan.</p>
  <form method="POST" action="{{ route('admin.pengurus.store') }}" class="mt-4 grid gap-4 sm:grid-cols-3">
    @csrf
    <div>
      <label class="text-xs font-bold text-slate-600">Nama Lengkap</label>
      <input name="nama" required maxlength="100" value="{{ old('nama') }}" placeholder="Nama pengurus" class="mt-1.5 w-full border border-slate-200 rounded-2xl px-4 py-3 bg-slate-50/60">
    </div>
    <div>
      <label class="text-xs font-bold text-slate-600">Gmail Aktif</label>
      <input name="email" type="email" required maxlength="150" value="{{ old('email') }}" placeholder="nama@gmail.com" class="mt-1.5 w-full border border-slate-200 rounded-2xl px-4 py-3 bg-slate-50/60">
    </div>
    <div>
      <label class="text-xs font-bold text-slate-600">Nomor HP (opsional)</label>
      <input name="nomor_hp" maxlength="20" value="{{ old('nomor_hp') }}" placeholder="08xxxxxxxxxx" class="mt-1.5 w-full border border-slate-200 rounded-2xl px-4 py-3 bg-slate-50/60">
    </div>
    <div class="sm:col-span-3">
      <button class="bg-gradient-to-r from-blue-800 via-blue-700 to-sky-500 text-white font-bold rounded-2xl px-6 py-3 shadow-lg shadow-blue-600/30">Buat Akun Pengurus</button>
    </div>
  </form>
</div>
@endsection
