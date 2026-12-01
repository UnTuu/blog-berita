@extends('layouts.front')

@section('title', 'Halaman Tidak Ditemukan')

@section('content')
    <div class="card mx-auto max-w-xl items-center p-12 text-center">
        <p class="text-7xl font-extrabold text-primary/30">404</p>
        <h1 class="mt-2 text-2xl font-extrabold">Halaman tidak ditemukan</h1>
        <p class="mt-3 text-base-content/60">
            Berita atau halaman yang Anda cari mungkin sudah dipindahkan, dihapus, atau alamatnya salah ketik.
        </p>
        <a href="{{ route('home') }}" class="btn btn-primary mt-6">
            <x-icon name="home" class="size-5" /> Kembali ke Beranda
        </a>
    </div>
@endsection
