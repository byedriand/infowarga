@extends('layouts.admin')
@section('judul', 'Detail Aspirasi')
@section('konten')
@php
  $warnaStatus = [
    'menunggu' => 'bg-amber-100 text-amber-800 ring-amber-200',
    'divalidasi' => 'bg-sky-100 text-sky-800 ring-sky-200',
    'diterima' => 'bg-blue-100 text-blue-800 ring-blue-200',
    'dapat_ditangani_rt' => 'bg-violet-100 text-violet-800 ring-violet-200',
    'sedang_ditindaklanjuti' => 'bg-orange-100 text-orange-800 ring-orange-200',
    'selesai' => 'bg-emerald-100 text-emerald-800 ring-emerald-200',
  ];
  $alur = \App\Models\Aspirasi::STATUS_ALUR;
  $idxNow = array_search($aspirasi->status, array_keys($alur));
@endphp
<div class="muncul">
  <a href="{{ route('admin.aspirasi.index') }}" class="inline-flex items-center gap-1.5 text-sm font-bold text-blue-700 hover:text-blue-900 transition-colors">
    <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10.5 19.5L3 12l7.5-7.5M3 12h18"/></svg>
    Kembali ke daftar
  </a>
</div>

<div class="grid lg:grid-cols-3 gap-6 mt-4 items-start">
  <div class="lg:col-span-2 space-y-6">
    <section class="muncul kartu p-6 lg:p-7" style="animation-delay:80ms">
      <div class="flex flex-wrap items-center gap-2">
        <span class="text-[10px] font-extrabold uppercase tracking-wide bg-blue-100 text-blue-800 ring-1 ring-blue-200 rounded-full px-2.5 py-1">{{ $aspirasi->kategori }}</span>
        <span class="text-[10px] font-extrabold uppercase tracking-wide rounded-full px-2.5 py-1 ring-1 {{ $warnaStatus[$aspirasi->status] ?? 'bg-slate-100 text-slate-600 ring-slate-200' }}">{{ $aspirasi->labelStatus() }}</span>
        @if($idxNow !== false)<span class="text-[11px] font-bold text-slate-400">Tahap {{ $idxNow + 1 }} dari 6</span>@endif
      </div>
      <h2 class="text-2xl font-extrabold text-slate-900 tracking-tight mt-3">{{ $aspirasi->judul }}</h2>
      <div class="flex items-center gap-3 mt-3">
        @if($aspirasi->pengirim->foto)<img src="{{ $aspirasi->pengirim->foto_url }}" alt="Foto {{ $aspirasi->pengirim->nama }}" class="w-9 h-9 rounded-full object-cover ring-2 ring-sky-100 shrink-0">@else<span class="w-9 h-9 rounded-full bg-gradient-to-br from-sky-400 to-blue-700 text-white flex items-center justify-center text-xs font-extrabold shrink-0">{{ strtoupper(substr($aspirasi->pengirim->nama, 0, 1)) }}</span>@endif
        <p class="text-sm text-slate-500 font-medium">{{ $aspirasi->pengirim->nama }} <span class="text-slate-300 mx-0.5">•</span> {{ $aspirasi->pengirim->nomor_rumah }} <span class="text-slate-300 mx-0.5">•</span> {{ $aspirasi->created_at->format('d M Y H:i') }}</p>
      </div>
      <div class="mt-5 bg-slate-50 border border-slate-100 rounded-2xl px-5 py-4 text-[15px] leading-relaxed text-slate-700 whitespace-pre-line">{{ $aspirasi->isi }}</div>
      @if($aspirasi->gambar)
      <div class="mt-4">
        <p class="text-[11px] font-extrabold uppercase tracking-wide text-slate-400">Lampiran dari warga</p>
        @if($aspirasi->lampiran_gambar)
        <a href="{{ $aspirasi->gambar_url }}" target="_blank" title="Lihat foto lampiran ukuran penuh"><img src="{{ $aspirasi->gambar_url }}" alt="Foto lampiran warga" class="mt-2 w-full max-h-64 rounded-2xl border border-slate-200 object-cover"></a>
        @else
        <a href="{{ $aspirasi->gambar_url }}" target="_blank" class="mt-2 flex items-center gap-3 bg-slate-50 border border-slate-200 rounded-2xl px-4 py-3 hover:bg-blue-50 transition">
          <span class="w-10 h-10 rounded-xl bg-blue-100 text-blue-700 flex items-center justify-center shrink-0"><svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="1.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z"/></svg></span>
          <span class="min-w-0"><span class="block text-sm font-bold text-slate-700 truncate">{{ $aspirasi->lampiran_nama }}</span><span class="block text-[11px] text-slate-400 font-medium">Ketuk untuk membuka / mengunduh lampiran warga</span></span>
        </a>
        @endif
      </div>
      @endif

      <h3 class="font-extrabold text-slate-900 mt-8">Perjalanan Status</h3>
      <ol class="mt-4">
        @foreach($alur as $val => $label)
        @php $i = $loop->index; $lewat = $idxNow !== false && $i < $idxNow; $kini = $idxNow !== false && $i === $idxNow; @endphp
        <li class="relative flex gap-4 pb-6 last:pb-0">
          @if(!$loop->last)<span class="absolute left-[15px] top-9 bottom-0 w-0.5 rounded {{ $lewat || $kini ? 'bg-gradient-to-b from-blue-500 to-sky-300' : 'bg-slate-200' }}"></span>@endif
          @if($lewat)
          <span class="relative w-8 h-8 rounded-full bg-gradient-to-br from-blue-600 to-sky-500 text-white flex items-center justify-center shadow-md shadow-blue-500/30 shrink-0">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
          </span>
          @elseif($kini && $val === 'selesai')
          <span class="relative w-8 h-8 rounded-full bg-gradient-to-br from-emerald-500 to-green-500 ring-4 ring-emerald-100 flex items-center justify-center shadow-md shadow-emerald-500/30 shrink-0">
            <svg class="w-4 h-4 text-white" fill="none" stroke="currentColor" stroke-width="2.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
          </span>
          @elseif($kini)
          <span class="relative w-8 h-8 rounded-full bg-gradient-to-br from-amber-400 to-orange-500 ring-4 ring-orange-100 flex items-center justify-center shadow-md shadow-orange-500/30 shrink-0">
            <span class="w-2.5 h-2.5 rounded-full bg-white animate-pulse"></span>
          </span>
          @else
          <span class="relative w-8 h-8 rounded-full bg-white border-2 border-slate-200 flex items-center justify-center text-[11px] font-extrabold text-slate-400 shrink-0">{{ $i + 1 }}</span>
          @endif
          <div class="pt-1">
            <div class="text-sm font-bold {{ $kini ? ($val === 'selesai' ? 'text-emerald-600' : 'text-orange-600') : ($lewat ? 'text-slate-700' : 'text-slate-400') }}">{{ $label }}@if($kini)<span class="ml-2 text-[10px] font-extrabold uppercase tracking-wide {{ $val === 'selesai' ? 'bg-emerald-100 text-emerald-700' : 'bg-orange-100 text-orange-700' }} rounded-full px-2 py-0.5 align-middle">Status saat ini</span>@endif</div>
          </div>
        </li>
        @endforeach
      </ol>
    </section>

    <section class="muncul kartu p-6 lg:p-7" style="animation-delay:160ms">
      <h3 class="font-extrabold text-slate-900">Riwayat Perubahan</h3>
      <ul class="mt-4">
        @foreach($aspirasi->riwayatStatus as $r)
        <li class="relative pl-6 pb-5 last:pb-0">
          @if(!$loop->last)<span class="absolute left-[5px] top-3 bottom-0 w-px bg-slate-200"></span>@endif
          <span class="absolute left-0 top-1.5 w-[11px] h-[11px] rounded-full bg-blue-600 ring-4 ring-blue-100"></span>
          <div class="text-sm font-bold text-slate-700">{{ \App\Models\Aspirasi::STATUS_ALUR[$r->status] ?? $r->status }}</div>
          <div class="text-[11px] text-slate-400 font-medium mt-0.5">{{ $r->created_at->format('d M Y H:i') }} oleh {{ $r->pengubah?->label_tampil ?? $r->pengubah?->nama ?? 'Sistem' }}</div>
          @if($r->catatan)<p class="text-sm text-slate-600 font-medium mt-1.5 bg-slate-50 border border-slate-100 rounded-xl px-3.5 py-2.5">{{ $r->catatan }}</p>@endif
          @if($r->gambar && $r->lampiran_gambar)<a href="{{ $r->gambar_url }}" target="_blank" title="Lihat foto bukti ukuran penuh"><img src="{{ $r->gambar_url }}" alt="Foto bukti penanganan" class="mt-2 h-28 rounded-xl border border-slate-200 object-cover"></a>@elseif($r->gambar)<a href="{{ $r->gambar_url }}" target="_blank" class="mt-2 inline-flex items-center gap-2.5 bg-slate-50 border border-slate-200 rounded-xl px-3 py-2 hover:bg-blue-50 transition"><span class="w-8 h-8 rounded-lg bg-blue-100 text-blue-700 flex items-center justify-center shrink-0"><svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="1.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z"/></svg></span><span class="text-xs font-bold text-slate-700">{{ $r->lampiran_nama }}</span></a>@endif
        </li>
        @endforeach
      </ul>
    </section>
  </div>

  @if($aspirasi->status === 'selesai')
  <div class="muncul kartu p-6 lg:p-7 lg:sticky lg:top-24 text-center" style="animation-delay:220ms">
    <span class="mx-auto w-14 h-14 rounded-full bg-gradient-to-br from-emerald-500 to-green-500 ring-8 ring-emerald-50 flex items-center justify-center shadow-lg shadow-emerald-500/30">
      <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" stroke-width="2.4" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
    </span>
    <h3 class="font-extrabold text-slate-900 mt-4">Aspirasi Selesai</h3>
    <p class="text-sm text-slate-500 font-medium mt-1.5 leading-relaxed">Ini tahap akhir (6 dari 6). Status yang sudah selesai <span class="font-bold text-slate-700">terkunci</span> dan tidak dapat diubah lagi, agar riwayat penanganan tetap sah.</p>
    @php $akhir = $aspirasi->riwayatStatus->last(); @endphp
    @if($akhir)
    <p class="text-[11px] text-slate-400 font-medium mt-3">Diselesaikan {{ $akhir->created_at->format('d M Y H:i') }} oleh {{ $akhir->pengubah?->label_tampil ?? $akhir->pengubah?->nama ?? 'Sistem' }}</p>
    @endif
    @if($aspirasi->diarsipkan_pada)
    <p class="mt-4 inline-block text-[11px] font-bold bg-amber-50 border border-amber-200 text-amber-700 rounded-full px-3 py-1.5">Diarsipkan {{ $aspirasi->diarsipkan_pada->format('d M Y H:i') }}</p>
    <form method="POST" action="{{ route('admin.aspirasi.kembalikan', $aspirasi) }}" class="mt-3">
      @csrf
      <button class="inline-flex items-center gap-1.5 px-4 py-2 bg-white border border-violet-200 hover:border-violet-400 text-violet-700 rounded-xl text-xs font-bold transition-all">Kembalikan dari Arsip</button>
    </form>
    @else
    <form method="POST" action="{{ route('admin.aspirasi.arsipkan', $aspirasi) }}" data-konfirmasi="Arsipkan aspirasi selesai ini? Daftar aktif jadi rapi, data tetap tersimpan dan bisa dikembalikan dari tab Arsip." class="mt-4">
      @csrf
      <button class="inline-flex items-center gap-1.5 px-4 py-2 bg-gradient-to-r from-violet-600 to-purple-500 hover:from-violet-700 hover:to-purple-600 text-white rounded-xl text-xs font-bold shadow-md shadow-violet-600/25 transition-all">Arsipkan Aspirasi Ini</button>
    </form>
    @endif
  </div>
  @else
  <form method="POST" enctype="multipart/form-data" action="{{ route('admin.aspirasi.status', $aspirasi) }}" data-konfirmasi="Simpan perubahan status aspirasi ini? Warga pengirim langsung menerima notifikasi status baru di aplikasi." class="muncul kartu p-6 lg:p-7 lg:sticky lg:top-24" style="animation-delay:220ms">
    @csrf
    <div class="flex items-center gap-3">
      <span class="w-9 h-9 rounded-xl bg-gradient-to-br from-blue-600 to-sky-500 text-white flex items-center justify-center shadow-md shadow-blue-500/30">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="1.9" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M16.023 9.348h4.992v-.001M2.985 19.644v-4.992m0 0h4.992m-4.993 0l3.181 3.183a8.25 8.25 0 0013.803-3.7M4.031 9.865a8.25 8.25 0 0113.803-3.7l3.181 3.182m0-4.991v4.99"/></svg>
      </span>
      <h3 class="font-extrabold text-slate-900">Ubah Status</h3>
    </div>

    @if($errors->any())
    <div class="mt-4 bg-red-50 border border-red-200 text-red-700 rounded-2xl px-4 py-3 text-sm font-medium">
      <ul class="list-disc list-inside space-y-0.5">
        @foreach($errors->all() as $e)<li>{{ $e }}</li>@endforeach
      </ul>
    </div>
    @endif

    <label class="block mt-5 text-sm font-bold text-slate-700">Status baru</label>
    <select name="status" class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium bg-white focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition">
      @foreach(\App\Models\Aspirasi::STATUS_ALUR as $val => $label)
      <option value="{{ $val }}" @selected($aspirasi->status === $val)>{{ $label }}</option>
      @endforeach
    </select>

    <label class="block mt-4 text-sm font-bold text-slate-700">Catatan (opsional)</label>
    <textarea name="catatan" rows="3" placeholder="Mis. sudah diteruskan ke petugas kebersihan" class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium placeholder-slate-400 focus:outline-none focus:ring-4 focus:ring-blue-100 focus:border-blue-500 transition"></textarea>

    <label class="block mt-4 text-sm font-bold text-slate-700">Lampiran Bukti (opsional)</label>
    <input type="file" name="gambar" accept=".jpg,.jpeg,.png,.webp,.pdf,.doc,.docx,.xls,.xlsx,.ppt,.pptx,.txt,.zip" class="mt-1.5 w-full text-sm font-medium text-slate-600 file:mr-3 file:py-2 file:px-4 file:rounded-lg file:border-0 file:bg-blue-50 file:text-blue-700 file:font-bold hover:file:bg-blue-100 transition">
    <p class="text-[11px] text-slate-400 font-medium mt-1.5 leading-relaxed">Lampirkan bukti penanganan — foto (JPG/PNG/WebP) atau dokumen (PDF, Word, Excel, PowerPoint, TXT, ZIP), maks 20 MB. Tampil di linimasa warga.</p>
    <img id="pratinjauGambar" alt="Pratinjau foto bukti" class="hidden mt-3 w-full max-h-44 object-cover rounded-xl border border-slate-200">
    <div id="pratinjauFile" class="hidden mt-3 flex items-center gap-3 bg-slate-50 border border-slate-200 rounded-xl px-3.5 py-2.5">
      <span class="w-9 h-9 rounded-lg bg-blue-100 text-blue-700 flex items-center justify-center shrink-0"><svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="1.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z"/></svg></span>
      <span id="pratinjauNama" class="text-sm font-bold text-slate-700 truncate"></span>
    </div>
    <script>
      document.querySelector('input[name="gambar"]').addEventListener('change', function (e) {
        var f = e.target.files[0], img = document.getElementById('pratinjauGambar'), chip = document.getElementById('pratinjauFile');
        if (!f) return;
        if (f.type.indexOf('image/') === 0) { img.src = URL.createObjectURL(f); img.classList.remove('hidden'); chip.classList.add('hidden'); }
        else { document.getElementById('pratinjauNama').textContent = f.name; chip.classList.remove('hidden'); chip.classList.add('flex'); img.classList.add('hidden'); }
      });
    </script>

    <button class="mt-5 w-full inline-flex items-center justify-center gap-2 bg-gradient-to-r from-blue-700 to-sky-500 hover:from-blue-800 hover:to-sky-600 text-white font-bold rounded-xl py-3 text-sm shadow-lg shadow-blue-600/25 transition-all hover:-translate-y-0.5">
      <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
      Simpan Status
    </button>
    <p class="flex items-start gap-1.5 text-[11px] text-slate-400 font-medium mt-3 leading-relaxed">
      <svg class="w-3.5 h-3.5 shrink-0 mt-px" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M14.857 17.082a23.848 23.848 0 005.454-1.31A8.967 8.967 0 0118 9.75v-.7V9A6 6 0 006 9v.75a8.967 8.967 0 01-2.312 6.022c1.733.64 3.56 1.085 5.455 1.31m5.714 0a24.255 24.255 0 01-5.714 0m5.714 0a3 3 0 11-5.714 0"/></svg>
      Warga menerima notifikasi di aplikasi setiap status berubah.
    </p>
  </form>
  @endif
</div>
@endsection
