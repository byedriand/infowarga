@extends('layouts.admin')
@section('judul', 'Aspirasi Warga')
@section('konten')
<h1 class="text-2xl font-extrabold">Aspirasi Warga</h1>
@if(!$bisaLihatIsi)
<div class="mt-3 bg-amber-50 border border-amber-200 text-amber-800 text-sm rounded-xl px-4 py-3">
  Anda masuk sebagai Sekretaris RT. Sesuai ketentuan, <b>isi aspirasi warga bersifat rahasia</b> dan hanya dapat dilihat Pak RT. Anda tetap dapat memantau jumlah dan status aspirasi.
</div>
@endif
<div class="bg-white rounded-2xl border mt-5 divide-y">
  @forelse($list as $a)
  <div class="p-4 flex justify-between gap-4">
    <div>
      @if($bisaLihatIsi)
        <a href="{{ route('admin.aspirasi.show', $a) }}" class="font-bold text-blue-700 hover:underline">{{ $a->judul }}</a>
        <p class="text-sm text-slate-600 mt-1">{{ \Illuminate\Support\Str::limit($a->isi, 140) }}</p>
      @else
        <span class="font-bold">{{ $a->judul }}</span>
        <p class="text-sm text-slate-400 mt-1 flex items-center gap-1">🔒 Isi aspirasi terkunci untuk Sekretaris RT.</p>
      @endif
      <div class="text-xs text-slate-400 mt-1">{{ ucfirst($a->kategori) }} — {{ $a->pengirim->nama }} — {{ $a->created_at->format('d M Y H:i') }}</div>
    </div>
    <span class="shrink-0 text-xs font-bold bg-blue-100 text-blue-800 rounded-full px-2 py-1 h-fit">{{ $a->labelStatus() }}</span>
  </div>
  @empty
  <div class="p-6 text-slate-500 text-sm">Belum ada aspirasi masuk.</div>
  @endforelse
</div>
<div class="mt-4">{{ $list->links() }}</div>
@endsection
