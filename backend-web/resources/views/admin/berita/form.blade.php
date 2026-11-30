@extends('layouts.admin')
@section('judul', $item ? 'Ubah Berita Penting' : 'Terbitkan Berita Penting')
@section('konten')
<div class="muncul max-w-4xl mx-auto">
  <a href="{{ route('admin.berita.index') }}" class="inline-flex items-center gap-1.5 text-sm font-bold text-blue-700 hover:text-blue-900 transition-colors">
    <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10.5 19.5L3 12l7.5-7.5M3 12h18"/></svg>
    Kembali ke daftar
  </a>
  <h2 class="mt-3 text-2xl lg:text-[28px] font-extrabold text-slate-900 tracking-tight">{{ $item ? 'Ubah Berita Penting' : 'Terbitkan Berita Penting' }}</h2>
  <p class="mt-1 text-sm text-slate-500 font-medium">{{ $item ? 'Perbarui isi berita di bawah ini.' : 'Berita penting sampai ke warga setelah terverifikasi.' }}</p>
</div>

<form method="POST" enctype="multipart/form-data" action="{{ $item ? route('admin.berita.update', $item) : route('admin.berita.store') }}" data-konfirmasi="{{ $item ? 'Simpan perubahan berita penting ini? Pastikan kategori, judul, dan deskripsi sudah benar.' : 'Terbitkan berita penting ini sekarang? Pastikan kategori, judul, dan deskripsi sudah benar sebelum terkirim.' }}" class="muncul kartu p-6 lg:p-7 mt-6 max-w-4xl mx-auto" style="animation-delay:100ms">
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
  <textarea name="deskripsi" rows="8" required placeholder="Tulis rincian berita penting untuk warga..." oninput="this.style.height='auto';this.style.height=(this.scrollHeight+2)+'px'" class="mt-1.5 w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm font-medium placeholder-slate-400 focus:outline-none focus:ring-4 focus:ring-rose-100 focus:border-rose-400 transition overflow-hidden resize-none leading-relaxed">{{ old('deskripsi', $item?->deskripsi) }}</textarea>
  <p class="text-[11px] text-slate-400 font-medium mt-1.5">Kolom ini memanjang otomatis mengikuti isi tulisan — tidak perlu ditarik manual.</p>

  <label class="block mt-5 text-sm font-bold text-slate-700">Lampiran <span class="font-semibold text-slate-400">(opsional — foto atau dokumen)</span></label>
  @if($item?->gambar_url)
  <div class="mt-2 flex items-center gap-4 bg-slate-50 border border-slate-100 rounded-2xl p-3">
    @if($item->lampiran_gambar)
    <img src="{{ $item->gambar_url }}" alt="Lampiran saat ini" class="w-20 h-20 rounded-xl object-cover border border-slate-200">
    @else
    <span class="w-20 h-20 rounded-xl bg-blue-100 text-blue-700 flex items-center justify-center shrink-0"><svg class="w-8 h-8" fill="none" stroke="currentColor" stroke-width="1.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z"/></svg></span>
    @endif
    <div>
      <div class="text-xs font-bold text-slate-600">Lampiran saat ini</div>
      <div class="text-[11px] text-slate-400 font-medium truncate max-w-[220px]">{{ $item->lampiran_nama }}</div>
      <label class="mt-1.5 flex items-center gap-2 text-xs font-semibold text-red-600 cursor-pointer"><input type="checkbox" name="hapus_gambar" value="1" class="rounded border-slate-300"> Hapus lampiran ini</label>
    </div>
  </div>
  @endif
  <input type="file" name="gambar" accept=".jpg,.jpeg,.png,.webp,.pdf,.doc,.docx,.xls,.xlsx,.ppt,.pptx,.txt,.zip" class="mt-2 w-full border border-slate-200 rounded-xl px-3 py-2 text-sm text-slate-500 font-medium bg-white file:mr-3 file:px-4 file:py-1.5 file:rounded-lg file:border-0 file:bg-rose-50 file:text-rose-700 file:font-bold file:text-xs hover:file:bg-rose-100 transition">
  <p class="text-[11px] text-slate-400 font-medium mt-1.5">Foto (JPG/PNG/WebP) atau dokumen (PDF, Word, Excel, PowerPoint, TXT, ZIP) — maks 20 MB. Lampiran tampil di web dan di aplikasi warga.</p>
  <img id="pratinjauGambar" alt="Pratinjau foto baru" class="hidden mt-3 w-full max-h-80 object-contain bg-slate-50 rounded-2xl border border-slate-200 p-2">
  <div id="pratinjauFile" class="hidden mt-3 flex items-center gap-3 bg-slate-50 border border-slate-200 rounded-2xl px-4 py-3">
    <span class="w-10 h-10 rounded-xl bg-blue-100 text-blue-700 flex items-center justify-center shrink-0"><svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="1.6" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m2.25 0H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 00-9-9z"/></svg></span>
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

  @if(!$item && !auth()->user()->isPakRt())
  <div class="mt-4 flex items-start gap-2.5 bg-amber-50 border border-amber-200 text-amber-800 rounded-2xl px-4 py-3 text-xs font-medium leading-relaxed">
    <svg class="w-4 h-4 shrink-0 mt-px text-amber-500" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 6v6h4.5m4.5 0a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
    <span>Berita dari Sekretaris berstatus menunggu sampai diverifikasi Pak RT, lalu terkirim ke warga.</span>
  </div>
  @endif

  <div class="mt-6 flex flex-wrap gap-2.5">
    <button class="inline-flex items-center gap-2 bg-gradient-to-r from-rose-600 to-red-500 hover:from-rose-700 hover:to-red-600 text-white px-6 py-2.5 rounded-xl font-bold text-sm shadow-lg shadow-rose-600/25 transition-all hover:-translate-y-0.5">
      <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5"/></svg>
      {{ $item ? 'Simpan Perubahan' : 'Terbitkan Berita' }}
    </button>
    <a href="{{ route('admin.berita.index') }}" class="px-6 py-2.5 bg-white border border-slate-300 hover:border-slate-400 rounded-xl font-bold text-sm text-slate-600 transition-all">Batal</a>
  </div>
</form>
@endsection
