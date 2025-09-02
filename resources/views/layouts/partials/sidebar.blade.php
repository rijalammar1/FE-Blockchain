@php
    $sidebarData[] = getSidebarData();
@endphp

<body id="body-pd" class="body-pd">
    <header class="header" id="header">
        <div class="header_toggle">
            <i class='bx bx-menu' id="header-toggle"></i>
        </div>
        <div class="btn btn-sm btn-primary">
            {{ auth()->user()->name }}
        </div>
    </header>

    <!-- Overlay -->
    <div class="backdrop" id="backdrop"></div>

    <div class="l-navbar" id="nav-bar">
        <nav class="nav-template">
            <!-- Tombol close (hanya di mobile) -->
            <div class="nav_close" id="nav-close">
                <i class='bx bx-x'></i>
            </div>

            <div>
                <a href="#" class="nav_logo">
                    <i class='bx bx-layer nav_logo-icon'></i>
                    <span class="nav_logo-name">{{ config('app.name') }}</span>
                </a>
                <div class="nav_list">
                    @foreach ($sidebarData[0] as $sidebar)
                        @hasrole($sidebar['role'])
                            <x-anchorSidebar 
                                route="{{ $sidebar['route'] }}" 
                                icon="{{ $sidebar['icon'] }}"
                                name="{{ $sidebar['name'] }}" 
                                class="{{ request()->routeIs($sidebar['route']) ? 'active' : '' }}" />
                        @endhasrole
                    @endforeach
                </div>
            </div>

            <form action="{{ route('logout') }}" method="post" id="logout-form" style="display:none">@csrf</form>
            <a href="#" id='logout-btn' class="nav_link">
                <i class='bx bx-log-out nav_icon'></i>
                <span class="nav_name">Logout</span>
            </a>
        </nav>
    </div>

    <div class="height-100 bg-light">
        @yield('content')
    </div>

    <style>
        /* Overlay */
        .backdrop {
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,.35);
            opacity: 0;
            pointer-events: none;
            transition: .3s;
            z-index: 1001;
        }
        .backdrop.show { opacity: 1; pointer-events: auto; }

        /* Sidebar */
        .l-navbar {
            position: fixed;
            top: 0;
            left: -260px;
            width: 260px;
            height: 100vh;
            background-color: #fff;
            transition: 0.4s;
            z-index: 1002;
            overflow-y: auto;
            box-shadow: 2px 0 6px rgba(0,0,0,0.12);
        }
        .l-navbar.show { left: 0; }

        /* Close btn di sidebar */
        .nav_close {
            font-size: 1.8rem;
            cursor: pointer;
            text-align: right;
            padding: 12px 16px 0 16px;
            display: none;
        }

        /* Body padding */
        .body-pd { padding-left: 0; transition: 0.4s; }
        .body-pd.show { padding-left: 260px; }

        /* Nav item active/hover */
        .nav_link {
            display: flex;
            align-items: center;
            padding: 12px 16px;
            color: #333;
            text-decoration: none;
            transition: 0.3s;
        }
        .nav_link:hover,
        .nav_link.active {
            background-color: #3085d6;
            color: #fff;
        }

        /* Responsive */
        @media (max-width: 767px) {
            .nav_close { display: block; }
            .body-pd.show { padding-left: 0; }
        }
        @media (min-width: 768px) {
            .l-navbar { left: 0; }
            .backdrop { display: none; }
            .body-pd { padding-left: 260px; }
        }
    </style>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const nav = document.getElementById('nav-bar');
            const bodyPd = document.getElementById('body-pd');
            const toggleIcon = document.getElementById('header-toggle');
            const navClose = document.getElementById('nav-close');
            const backdrop = document.getElementById('backdrop');

            function openSidebar() {
                nav.classList.add('show');
                bodyPd.classList.add('show');
                backdrop.classList.add('show');
                toggleIcon.classList.remove('bx-menu');
                toggleIcon.classList.add('bx-x');
            }

            function closeSidebar() {
                nav.classList.remove('show');
                bodyPd.classList.remove('show');
                backdrop.classList.remove('show');
                toggleIcon.classList.add('bx-menu');
                toggleIcon.classList.remove('bx-x');
            }

            function toggleSidebar() {
                if (nav.classList.contains('show')) closeSidebar();
                else openSidebar();
            }

            toggleIcon.addEventListener('click', toggleSidebar);
            if (navClose) navClose.addEventListener('click', closeSidebar);
            if (backdrop) backdrop.addEventListener('click', closeSidebar);
            window.addEventListener('keydown', (e) => { if (e.key === 'Escape') closeSidebar(); });

            // Highlight menu klik (untuk mobile)
            document.querySelectorAll('.nav_link').forEach(link => {
                link.addEventListener('click', function () {
                    document.querySelectorAll('.nav_link').forEach(l => l.classList.remove('active'));
                    this.classList.add('active');
                    if (window.innerWidth < 768) closeSidebar(); // auto close setelah klik di mobile
                });
            });

            // Logout confirm
            const logoutBtn = document.getElementById('logout-btn');
            if (logoutBtn) {
                logoutBtn.addEventListener('click', function (e) {
                    e.preventDefault();
                    Swal.fire({
                        title: 'Are you sure?',
                        text: "You want to logout?",
                        icon: 'warning',
                        showCancelButton: true,
                        confirmButtonColor: '#3085d6',
                        cancelButtonColor: '#d33',
                        confirmButtonText: 'Yes, logout!'
                    }).then((result) => {
                        if (result.isConfirmed) {
                            document.getElementById('logout-form').submit();
                        }
                    });
                });
            }
        });
    </script>
</body>
