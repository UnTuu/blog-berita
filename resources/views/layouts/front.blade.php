<!DOCTYPE html>
<html lang="id" data-theme="light">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('title', 'Berita Terkini Hari Ini') - {{ config('app.name') }}</title>
    <meta name="description" content="@yield('meta_description', 'Portal Berita menyajikan kabar nasional, teknologi, ekonomi, olahraga, dan hiburan yang terbaru dan terpercaya.')">

    {{-- Open Graph: tampilan pratinjau saat tautan dibagikan --}}
    <meta property="og:site_name" content="{{ config('app.name') }}">
    <meta property="og:type" content="@yield('og_type', 'website')">
    <meta property="og:title" content="@yield('title', 'Berita Terkini Hari Ini')">
    <meta property="og:description" content="@yield('meta_description', 'Portal Berita menyajikan kabar terbaru setiap hari.')">
    <meta property="og:url" content="{{ url()->current() }}">
    @hasSection('meta_image')
        <meta property="og:image" content="@yield('meta_image')">
    @endif
    <meta name="theme-color" content="#e11d48">
    @include('partials.favicon')

    <link rel="preconnect" href="https://fonts.bunny.net">
    <link href="https://fonts.bunny.net/css?family=plus-jakarta-sans:400,500,600,700,800" rel="stylesheet">
    @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body class="bg-base-200 font-sans antialiased">

    {{-- TOP BAR --}}
    <div class="bg-slate-900 text-xs text-slate-300">
        <div class="mx-auto flex max-w-7xl items-center justify-between px-4 py-2">
            <span class="flex items-center gap-1.5">
                <x-icon name="calendar" class="size-4" /> {{ now()->translatedFormat('l, d F Y') }}
            </span>
            <span class="hidden sm:inline">Kabar terbaru setiap hari</span>
        </div>
    </div>

    {{-- HEADER + NAVIGASI --}}
    <header x-data="{ menuOpen: false }" class="sticky top-0 z-30 bg-base-100 shadow-sm">
        <div class="navbar mx-auto max-w-7xl px-4 py-3">
            <div class="navbar-start">
                <a href="{{ route('home') }}" class="flex items-center gap-2">
                    <span class="flex size-10 items-center justify-center rounded-xl bg-gradient-to-br from-primary to-orange-500 text-white shadow-lg shadow-primary/30">
                        <x-icon name="newspaper" class="size-6" />
                    </span>
                    <span class="text-2xl font-extrabold tracking-tight">Portal<span class="text-primary">Berita</span></span>
                </a>
            </div>
            <div class="navbar-end gap-2">
                <button @click="menuOpen = !menuOpen" class="btn btn-text btn-square md:hidden" aria-label="Menu">
                    <x-icon name="menu" class="size-6" x-show="!menuOpen" />
                    <x-icon name="x-mark" class="size-6" x-show="menuOpen" x-cloak />
                </button>
            </div>
        </div>

        <nav class="bg-primary">
            <div :class="menuOpen ? 'block' : 'hidden'" class="mx-auto max-w-7xl px-4 md:block">
                <ul class="flex flex-col py-2 text-sm font-semibold text-primary-content md:flex-row md:items-center md:gap-1 md:py-0">
                    <li>
                        <a href="{{ route('home') }}"
                           class="flex items-center gap-1.5 px-3 py-3 hover:bg-black/15 {{ request()->routeIs('home') ? 'bg-black/20' : '' }}">
                            <x-icon name="home" class="size-4" /> Beranda
                        </a>
                    </li>
                    @foreach ($navCategories as $navCategory)
                        <li>
                            <a href="{{ route('news.category', $navCategory) }}"
                               class="block px-3 py-3 hover:bg-black/15 {{ request()->is('kategori/' . $navCategory->slug) ? 'bg-black/20' : '' }}">
                                {{ $navCategory->name }}
                            </a>
                        </li>
                    @endforeach
                </ul>
            </div>
        </nav>
    </header>

    <main class="mx-auto max-w-7xl px-4 py-8">
        @yield('content')
    </main>

    {{-- FOOTER --}}
    <footer class="mt-12 bg-slate-900 text-slate-400">
        <div class="footer mx-auto max-w-7xl px-4 py-12">
            <div>
                <p class="text-xl font-extrabold text-white">Portal<span class="text-primary">Berita</span></p>
                <p class="mt-3 max-w-xs text-sm leading-relaxed">Menyajikan kabar nasional, teknologi, ekonomi, olahraga, dan hiburan secara ringkas dan mudah dibaca.</p>
            </div>
            <div>
                <p class="footer-title text-white opacity-100">Kategori</p>
                <ul class="grid grid-cols-2 gap-2 text-sm">
                    @foreach ($navCategories as $navCategory)
                        <li><a href="{{ route('news.category', $navCategory) }}" class="link link-hover text-slate-400 hover:text-white">{{ $navCategory->name }}</a></li>
                    @endforeach
                </ul>
            </div>
        </div>
        <div class="border-t border-white/10 py-4">
            <div class="mx-auto flex max-w-7xl flex-col items-center justify-between gap-2 px-4 text-xs sm:flex-row">
                <span>&copy; {{ date('Y') }} {{ config('app.name') }}. Hak cipta dilindungi.</span>
                <a href="{{ route('login') }}" class="hover:text-white">Masuk Redaksi</a>
            </div>
        </div>
    </footer>

    {{-- Tombol kembali ke atas (Alpine.js) --}}
    <div x-data="{ show: false }" @scroll.window="show = window.scrollY > 400" x-cloak>
        <button x-show="show" x-transition @click="window.scrollTo({ top: 0, behavior: 'smooth' })"
                class="btn btn-circle btn-primary fixed right-5 bottom-5 z-40 shadow-lg" aria-label="Kembali ke atas">
            <x-icon name="chevron-down" class="size-5 rotate-180" />
        </button>
    </div>

</body>
</html>
