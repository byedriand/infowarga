@extends('layouts.admin')
@section('judul', 'Tagihan Langganan')
@section('konten')
<div class="muncul">
  <span class="inline-flex text-[11px] font-extrabold tracking-[0.14em] text-blue-700 bg-blue-100 ring-1 ring-blue-200 rounded-full px-3 py-1">TAGIHAN LANGGANAN</span>
  <h2 class="mt-3 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">Tagihan Langganan Info Warga</h2>
  <p class="mt-1 text-sm text-slate-500 font-medium">Langganan {{ $rt->label() }} dibayar ke tim pengembang Info Warga. Bayar via QRIS, unggah buktinya, masa aktif bertambah setelah tim mengonfirmasi.</p>
</div>

<div class="grid lg:grid-cols-3 gap-5 mt-6">
  <div class="muncul kartu p-6" style="animation-delay:60ms">
    <div class="text-xs font-extrabold tracking-wider text-slate-400">STATUS LANGGANAN</div>
    @if($keadaan === 'lunas')
      <div class="mt-2 text-xl font-extrabold text-emerald-600">Sudah Dibayar</div>
      <p class="text-sm text-slate-500 font-medium mt-1">Langganan aktif sampai {{ $sampai->translatedFormat('d F Y') }}. Tagihan berikutnya muncul 7 hari sebelum jatuh tempo.</p>
    @elseif($keadaan === 'segera')
      <div class="mt-2 text-xl font-extrabold text-amber-600">Segera Jatuh Tempo</div>
      <p class="text-sm text-slate-500 font-medium mt-1">Jatuh tempo {{ $sampai->translatedFormat('d F Y') }}. Bayar sekarang agar langganan tidak terputus.</p>
    @elseif($keadaan === 'telat')
      <div class="mt-2 text-xl font-extrabold text-red-600">Terlambat</div>
      <p class="text-sm text-slate-500 font-medium mt-1">Langganan berakhir {{ $sampai->translatedFormat('d F Y') }}. Segera bayar dan unggah buktinya.</p>
    @else
      <div class="mt-2 text-xl font-extrabold text-amber-600">Masa Perkenalan</div>
      <p class="text-sm text-slate-500 font-medium mt-1">Dashboard tetap bisa dipakai. Tagihan pertama berlaku setelah kesepakatan dengan tim Info Warga.</p>
    @endif
    <div class="mt-5 pt-4 border-t border-slate-100">
      <div class="text-xs font-extrabold tracking-wider text-slate-400">TARIF</div>
      <div class="mt-1 text-2xl font-extrabold text-slate-900">Rp{{ number_format($tarif, 0, ',', '.') }}<span class="text-sm font-bold text-slate-400"> / bulan</span></div>
      <p class="text-xs text-slate-400 font-medium mt-1">Periode tagihan: {{ $periode }}</p>
    </div>
  </div>

  <div class="muncul kartu p-6 text-center" style="animation-delay:120ms">
    @if($keadaan === 'lunas')
    <div class="h-full flex flex-col items-center justify-center py-8">
      <span class="w-16 h-16 rounded-full bg-emerald-100 ring-1 ring-emerald-200 flex items-center justify-center">
        <svg class="w-8 h-8 text-emerald-600" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
      </span>
      <div class="mt-4 text-lg font-extrabold text-slate-800">Pembayaran Sudah Dibayar</div>
      <p class="text-sm text-slate-500 font-medium mt-1">Tidak ada tagihan saat ini. QRIS muncul lagi 7 hari sebelum jatuh tempo {{ $sampai->translatedFormat('d F Y') }}.</p>
    </div>
    @else
    <div class="text-xs font-extrabold tracking-wider {{ $keadaan === 'telat' ? 'text-red-500' : 'text-slate-400' }}">{{ $keadaan === 'telat' ? 'TAGIHAN TERLAMBAT — SCAN QRIS' : 'SCAN QRIS' }}</div>
    @if($qrisAda)
      <img src="{{ asset('qris-info-warga.png') }}" alt="QRIS Info Warga" class="mx-auto mt-4 w-52 h-52 object-contain rounded-2xl border border-slate-200">
      <p class="text-xs text-slate-400 font-medium mt-3">Atas nama tim pengembang Info Warga. Masukkan nominal Rp{{ number_format($tarif, 0, ',', '.') }}.</p>
    @else
      <div class="mx-auto mt-4 w-52 h-52 rounded-2xl border-2 border-dashed border-slate-200 bg-slate-50 flex flex-col items-center justify-center gap-2 px-4">
        <svg class="w-10 h-10 text-slate-300" fill="none" stroke="currentColor" stroke-width="1.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3.75 4.875c0-.621.504-1.125 1.125-1.125H9.75v4.5H4.875a1.125 1.125 0 01-1.125-1.125v-2.25zM3.75 14.25v4.875c0 .621.504 1.125 1.125 1.125H9.75v-4.5H4.875a1.125 1.125 0 01-1.125-1.125zM14.25 4.875c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125v2.25c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 01-1.125-1.125v-2.25zM14.25 14.25h4.5v4.5h-4.5v-4.5z"/></svg>
        <p class="text-xs font-bold text-slate-400 leading-relaxed">QRIS belum dipasang tim Info Warga</p>
      </div>
      <p class="text-xs text-slate-400 font-medium mt-3">Kode QRIS resmi akan tampil di sini setelah tim menyiapkannya.</p>
    @endif
    @endif
  </div>

  <form method="POST" action="{{ route('admin.tagihan.store') }}" enctype="multipart/form-data" class="muncul kartu p-6" style="animation-delay:180ms">
    @csrf
    <div class="text-xs font-extrabold tracking-wider text-slate-400">KONFIRMASI PEMBAYARAN</div>
    <p class="text-sm text-slate-500 font-medium mt-2 leading-relaxed">Sudah bayar? Unggah tangkapan layar bukti pembayaran QRIS di sini.</p>
    @if($errors->any())
    <div class="mt-3 bg-red-50 border border-red-200 text-red-700 rounded-xl px-3.5 py-2.5 text-xs font-medium">{{ $errors->first() }}</div>
    @endif
    <input type="file" name="bukti" accept=".jpg,.jpeg,.png,.webp,.pdf" required class="mt-4 w-full text-sm font-medium text-slate-600 file:mr-3 file:rounded-lg file:border-0 file:bg-blue-50 file:px-3.5 file:py-2 file:text-xs file:font-bold file:text-blue-700 hover:file:bg-blue-100">
    <button class="mt-4 w-full bg-gradient-to-r from-blue-700 to-sky-500 hover:from-blue-800 hover:to-sky-600 text-white px-6 py-2.5 rounded-xl font-bold text-sm shadow-lg shadow-blue-600/25 transition-all hover:-translate-y-0.5">Kirim Bukti Pembayaran</button>
    <p class="text-[11px] text-slate-400 font-medium mt-3 leading-relaxed">Bukti diperiksa tim Info Warga. Masa aktif bertambah 1 bulan setelah terkonfirmasi.</p>
  </form>
</div>

<div class="muncul kartu mt-5 overflow-hidden" style="animation-delay:240ms">
  <div class="px-6 py-4 border-b border-slate-100 font-extrabold text-slate-800">Riwayat Pembayaran</div>
  @if($riwayat->isEmpty())
    <p class="px-6 py-8 text-sm text-slate-400 font-medium text-center">Belum ada pembayaran tercatat.</p>
  @else
  <table class="w-full text-sm">
    <thead>
      <tr class="bg-blue-700 text-white text-left">
        <th class="px-6 py-3 font-bold">Periode</th>
        <th class="px-6 py-3 font-bold">Jumlah</th>
        <th class="px-6 py-3 font-bold">Dibayar Oleh</th>
        <th class="px-6 py-3 font-bold">Tanggal</th>
        <th class="px-6 py-3 font-bold">Status</th>
        <th class="px-6 py-3 font-bold text-right">Bukti</th>
      </tr>
    </thead>
    <tbody>
      @foreach($riwayat as $p)
      <tr class="border-t border-slate-100">
        <td class="px-6 py-3.5 font-bold text-slate-700">{{ $p->periode }}</td>
        <td class="px-6 py-3.5 text-slate-500 font-medium">Rp{{ number_format($p->jumlah, 0, ',', '.') }}</td>
        <td class="px-6 py-3.5 text-slate-500 font-medium">{{ $p->pembayar?->nama ?? '—' }}</td>
        <td class="px-6 py-3.5 text-slate-500 font-medium">{{ $p->created_at->translatedFormat('d M Y, H.i') }}</td>
        <td class="px-6 py-3.5">
          @if($p->status === 'terkonfirmasi')
            <span class="inline-flex text-[11px] font-bold rounded-full px-2.5 py-1 bg-emerald-100 text-emerald-800 ring-1 ring-emerald-200">Terkonfirmasi</span>
          @elseif($p->status === 'ditolak')
            <span class="inline-flex text-[11px] font-bold rounded-full px-2.5 py-1 bg-red-100 text-red-700 ring-1 ring-red-200">Ditolak</span>
          @else
            <span class="inline-flex text-[11px] font-bold rounded-full px-2.5 py-1 bg-amber-100 text-amber-800 ring-1 ring-amber-200">Menunggu Konfirmasi</span>
          @endif
        </td>
        <td class="px-6 py-3.5 text-right">
          <span class="inline-flex items-center gap-2">
          @if($p->bukti_url)
          <a href="{{ $p->bukti_url }}" target="_blank" class="text-xs font-bold text-blue-700 bg-blue-50 border border-blue-200 rounded-full px-3.5 py-2 hover:bg-blue-100 transition-colors">Lihat</a>
          @endif
          @if($p->status !== 'terkonfirmasi')
          <form method="POST" action="{{ route('admin.tagihan.destroy', $p) }}" data-konfirmasi="Hapus riwayat pembayaran {{ $p->periode }} ini?" data-konfirmasi-tipe="bahaya">
            @csrf @method('DELETE')
            <button class="text-xs font-bold text-red-600 bg-white border border-red-200 rounded-full px-3.5 py-2 hover:bg-red-50 hover:border-red-400 transition-colors">Hapus</button>
          </form>
          @endif
          </span>
        </td>
      </tr>
      @endforeach
    </tbody>
  </table>
  @endif
</div>
@if(session('bayar_sukses'))
<div id="popup-bayar" class="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/55 backdrop-blur-sm px-4">
  <div class="bg-white rounded-3xl shadow-2xl max-w-sm w-full p-7 text-center">
    <span class="mx-auto w-16 h-16 rounded-full bg-emerald-100 ring-1 ring-emerald-200 flex items-center justify-center">
      <svg class="w-8 h-8 text-emerald-600" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
    </span>
    <h3 class="mt-4 text-xl font-extrabold text-slate-900">Pembayaran Sudah Selesai</h3>
    <p class="mt-2 text-sm text-slate-500 font-medium leading-relaxed">Bukti pembayaran terkirim ke tim Info Warga. Masa aktif bertambah 1 bulan setelah tim mengonfirmasi.</p>
    <button onclick="document.getElementById('popup-bayar').remove()" class="mt-5 w-full bg-gradient-to-r from-blue-700 to-sky-500 text-white px-6 py-2.5 rounded-xl font-bold text-sm shadow-lg shadow-blue-600/25">Mengerti</button>
  </div>
</div>
@endif
@endsection
