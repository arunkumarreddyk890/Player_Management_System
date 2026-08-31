<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>SportHub | Home</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background: #f5f7fb;
            color: #1e293b;
        }

        /* =========================
           NAVBAR
           ========================= */

        nav {
            height: 70px;
            background: white;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 7%;

            box-shadow: 0 3px 15px rgba(0, 0, 0, 0.08);

            position: sticky;
            top: 0;
            z-index: 100;
        }

        .logo {
            font-size: 25px;
            font-weight: bold;
            color: #2563eb;
        }

        .logo span {
            color: #7c3aed;
        }

        nav ul {
            display: flex;
            align-items: center;
            gap: 25px;
            list-style: none;
        }

        nav ul li {
            list-style: none;
        }

        nav ul li a {
            text-decoration: none;
            color: #475569;
            font-size: 14px;
            font-weight: bold;
            transition: 0.3s;
        }

        nav ul li a:hover {
            color: #2563eb;
        }

        .logout {
            background: #ef4444;
            color: white !important;
            padding: 9px 18px;
            border-radius: 8px;
        }

        .logout:hover {
            background: #dc2626 !important;
        }

        /* =========================
           HERO
           ========================= */

        .hero {
            min-height: 430px;

            padding: 60px 8%;

            display: flex;
            align-items: center;
            justify-content: space-between;

            gap: 50px;

            background: linear-gradient(
                135deg,
                #eff6ff,
                #eef2ff,
                #f5f3ff
            );
        }

        .hero-content {
            width: 52%;
        }

        .welcome-tag {
            display: inline-block;

            padding: 7px 15px;

            border-radius: 20px;

            background: #dbeafe;
            color: #2563eb;

            font-size: 13px;
            font-weight: bold;

            margin-bottom: 18px;
        }

        .hero h1 {
            font-size: 45px;
            line-height: 1.15;

            color: #172554;

            margin-bottom: 18px;
        }

        .hero h1 span {
            color: #2563eb;
        }

        .hero p {
            color: #64748b;

            font-size: 16px;

            line-height: 1.7;

            max-width: 560px;

            margin-bottom: 25px;
        }

        .hero-btn {
            display: inline-block;

            padding: 13px 25px;

            background: linear-gradient(
                135deg,
                #2563eb,
                #4f46e5
            );

            color: white;

            text-decoration: none;

            border-radius: 9px;

            font-weight: bold;

            transition: 0.3s;
        }

        .hero-btn:hover {
            transform: translateY(-3px);

            box-shadow:
                0 8px 20px
                rgba(37, 99, 235, 0.3);
        }

        /* HERO IMAGE */

        .hero-image {
            width: 42%;
            height: 300px;

            border-radius: 25px;

            background-image: url(
                "https://images.unsplash.com/photo-1461896836934-ffe607ba8211?auto=format&fit=crop&w=900&q=80"
            );

            background-size: cover;
            background-position: center;

            box-shadow:
                0 20px 40px
                rgba(0, 0, 0, 0.15);
        }

        /* =========================
           QUICK STATS
           ========================= */

        .stats {
            padding: 45px 8%;

            background: white;

            display: grid;

            grid-template-columns: repeat(4, 1fr);

            gap: 20px;
        }

        .stat-card {
            padding: 25px;

            background: #f8fafc;

            border-radius: 15px;

            text-align: center;

            border: 1px solid #e2e8f0;

            transition: 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-5px);

            box-shadow:
                0 10px 25px
                rgba(0, 0, 0, 0.08);
        }

        .stat-icon {
            font-size: 30px;
            margin-bottom: 10px;
        }

        .stat-card h2 {
            color: #2563eb;

            font-size: 28px;

            margin-bottom: 5px;
        }

        .stat-card p {
            color: #64748b;

            font-size: 13px;
        }

        /* =========================
           ABOUT / SERVICES
           ========================= */

        .about {
            padding: 70px 8%;

            text-align: center;

            background: #f8fafc;
        }

        .section-title {
            font-size: 32px;

            color: #172554;

            margin-bottom: 10px;
        }

        .section-subtitle {
            color: #64748b;

            margin-bottom: 40px;
        }

        .about-container {
            display: grid;

            grid-template-columns: repeat(3, 1fr);

            gap: 25px;
        }

        .about-card {
            background: white;

            padding: 35px 25px;

            border-radius: 18px;

            border: 1px solid #e2e8f0;

            text-align: left;

            transition: 0.3s;
        }

        .about-card:hover {
            transform: translateY(-6px);

            box-shadow:
                0 15px 30px
                rgba(0, 0, 0, 0.08);
        }

        .about-icon {
            width: 55px;
            height: 55px;

            border-radius: 14px;

            background: #dbeafe;

            display: flex;

            justify-content: center;

            align-items: center;

            font-size: 25px;

            margin-bottom: 18px;
        }

        .about-card h3 {
            margin-bottom: 10px;

            color: #1e293b;
        }

        .about-card p {
            color: #64748b;

            font-size: 14px;

            line-height: 1.7;
        }

        /* =========================
           PLAYER MANAGEMENT
           ========================= */

        .player-management {
            padding: 70px 8%;

            background: white;

            text-align: center;
        }

        .player-management-container {
            display: grid;

            grid-template-columns: repeat(3, 1fr);

            gap: 25px;

            margin-top: 10px;
        }

        .management-card {
            background: #f8fafc;

            padding: 35px 25px;

            border-radius: 18px;

            border: 1px solid #e2e8f0;

            text-align: center;

            transition: 0.3s;
        }

        .management-card:hover {
            transform: translateY(-8px);

            box-shadow:
                0 15px 30px
                rgba(0, 0, 0, 0.10);
        }

        .management-icon {
            width: 65px;
            height: 65px;

            margin: 0 auto 18px;

            border-radius: 16px;

            background: #dbeafe;

            display: flex;

            justify-content: center;

            align-items: center;

            font-size: 30px;
        }

        .management-card h3 {
            color: #1e293b;

            font-size: 20px;

            margin-bottom: 12px;
        }

        .management-card p {
            color: #64748b;

            font-size: 14px;

            line-height: 1.7;

            margin-bottom: 22px;
        }

        .management-btn {
            display: inline-block;

            padding: 11px 20px;

            background: linear-gradient(
                135deg,
                #2563eb,
                #4f46e5
            );

            color: white;

            text-decoration: none;

            border-radius: 8px;

            font-size: 14px;

            font-weight: bold;

            transition: 0.3s;
        }

        .management-btn:hover {
            transform: translateY(-2px);

            box-shadow:
                0 8px 18px
                rgba(37, 99, 235, 0.25);
        }

        /* =========================
           SPORTS
           ========================= */

        .sports {
            padding: 70px 8%;

            background: #f8fafc;

            text-align: center;
        }

        .sports-container {
            display: grid;

            grid-template-columns: repeat(4, 1fr);

            gap: 20px;
        }

        .sport-card {
            height: 180px;

            border-radius: 18px;

            overflow: hidden;

            position: relative;

            background-size: cover;

            background-position: center;

            display: flex;

            align-items: flex-end;

            padding: 20px;

            transition: 0.3s;
        }

        .sport-card:hover {
            transform: scale(1.03);
        }

        .sport-card::before {
            content: "";

            position: absolute;

            inset: 0;

            background: linear-gradient(
                transparent,
                rgba(0, 0, 0, 0.75)
            );
        }

        .sport-card h3 {
            position: relative;

            z-index: 1;

            color: white;

            font-size: 18px;
        }

        .cricket {
            background-image: url(
                "https://images.unsplash.com/photo-1531415074968-036ba1b575da?auto=format&fit=crop&w=600&q=80"
            );
        }

        .football {
            background-image: url(
                "https://images.unsplash.com/photo-1579952363873-27f3bade9f55?auto=format&fit=crop&w=600&q=80"
            );
        }

        .running {
            background-image: url(
                "https://images.unsplash.com/photo-1552674605-db6ffd4facb5?auto=format&fit=crop&w=600&q=80"
            );
        }

        .table-tennis {
            background-image: url(
                "https://images.unsplash.com/photo-1534158914592-062992fbe900?auto=format&fit=crop&w=600&q=80"
            );
        }

        /* =========================
           PROFILE CTA
           ========================= */

        .cta {
            margin: 60px 8%;

            padding: 55px;

            border-radius: 25px;

            text-align: center;

            color: white;

            background: linear-gradient(
                135deg,
                #2563eb,
                #4f46e5,
                #7c3aed
            );
        }

        .cta h2 {
            font-size: 30px;

            margin-bottom: 12px;
        }

        .cta p {
            color: #e0e7ff;

            margin-bottom: 25px;
        }

        .cta a {
            display: inline-block;

            padding: 13px 30px;

            border-radius: 9px;

            background: white;

            color: #2563eb;

            text-decoration: none;

            font-weight: bold;

            transition: 0.3s;
        }

        .cta a:hover {
            transform: translateY(-3px);
        }

        /* =========================
           FOOTER
           ========================= */

        footer {
            background: #0f172a;

            color: #94a3b8;

            padding: 30px;

            text-align: center;

            font-size: 14px;
        }

        footer span {
            color: #60a5fa;
        }

        /* =========================
           RESPONSIVE
           ========================= */

        @media (max-width: 900px) {

            .hero {
                flex-direction: column;
            }

            .hero-content {
                width: 100%;

                text-align: center;
            }

            .hero p {
                margin-left: auto;

                margin-right: auto;
            }

            .hero-image {
                width: 100%;
            }

            .stats {
                grid-template-columns: repeat(2, 1fr);
            }

            .about-container {
                grid-template-columns: repeat(2, 1fr);
            }

            .player-management-container {
                grid-template-columns: repeat(2, 1fr);
            }

            .sports-container {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 600px) {

            nav {
                height: auto;

                padding: 18px;

                flex-direction: column;

                gap: 15px;
            }

            nav ul {
                flex-wrap: wrap;

                justify-content: center;
            }

            .hero {
                padding: 50px 5%;
            }

            .hero h1 {
                font-size: 36px;
            }

            .hero-image {
                height: 250px;
            }

            .stats {
                grid-template-columns: 1fr 1fr;

                padding: 35px 5%;
            }

            .about-container {
                grid-template-columns: 1fr;
            }

            .player-management-container {
                grid-template-columns: 1fr;
            }

            .sports-container {
                grid-template-columns: 1fr 1fr;
            }

            .cta {
                margin: 40px 5%;

                padding: 40px 20px;
            }
        }

    </style>

</head>


<body>


    <!-- =========================
         NAVIGATION
         ========================= -->

    <nav>

        <div class="logo">
            Sport<span>Hub</span>
        </div>

        <ul>

            <li>
                <a href="home.jsp">
                    Home
                </a>
            </li>

            <li>
                <a href="profile">
                    Profile
                </a>
            </li>

            <li>
                <a href="allplayers">
                    All Players
                </a>
            </li>

            <li>
                <a href="#sports">
                    Sports
                </a>
            </li>

            <li>
                <a href="logout" class="logout">
                    Logout
                </a>
            </li>

        </ul>

    </nav>


    <!-- =========================
         WELCOME HERO
         ========================= -->

    <section class="hero">

        <div class="hero-content">

            <span class="welcome-tag">
                🏆 PLAYER DASHBOARD
            </span>

            <h1>
                Welcome to
                <span>SportHub</span>
            </h1>

            <p>
                You have successfully logged in.
                Manage your player profile, explore
                registered players and keep all your
                information organized in one place.
            </p>

            <a href="profile" class="hero-btn">
                View My Profile →
            </a>

        </div>


        <div class="hero-image"></div>

    </section>


    <!-- =========================
         QUICK STATS
         ========================= -->

    <section class="stats">

        <div class="stat-card">

            <div class="stat-icon">
                👤
            </div>

            <h2>
                100+
            </h2>

            <p>
                Registered Players
            </p>

        </div>


        <div class="stat-card">

            <div class="stat-icon">
                🏆
            </div>

            <h2>
                20+
            </h2>

            <p>
                Teams
            </p>

        </div>


        <div class="stat-card">

            <div class="stat-icon">
                ⚽
            </div>

            <h2>
                8+
            </h2>

            <p>
                Sports
            </p>

        </div>


        <div class="stat-card">

            <div class="stat-icon">
                ⭐
            </div>

            <h2>
                24/7
            </h2>

            <p>
                Platform Access
            </p>

        </div>

    </section>


    <!-- =========================
         ABOUT / SERVICES
         ========================= -->

    <section class="about">

        <h2 class="section-title">
            What You Can Do
        </h2>

        <p class="section-subtitle">
            Everything you need to manage your player account.
        </p>


        <div class="about-container">


            <div class="about-card">

                <div class="about-icon">
                    👤
                </div>

                <h3>
                    Manage Profile
                </h3>

                <p>
                    View and manage your personal
                    player information and account
                    details easily.
                </p>

            </div>


            <div class="about-card">

                <div class="about-icon">
                    🏆
                </div>

                <h3>
                    Player Management
                </h3>

                <p>
                    Keep track of player details,
                    jersey numbers, teams and
                    other important information.
                </p>

            </div>


            <div class="about-card">

                <div class="about-icon">
                    🔐
                </div>

                <h3>
                    Secure Account
                </h3>

                <p>
                    Your account provides a simple
                    and secure way to access your
                    player information.
                </p>

            </div>

        </div>

    </section>


    <!-- =========================
         PLAYER MANAGEMENT
         ========================= -->

    <section class="player-management">

        <h2 class="section-title">
            Player Management
        </h2>

        <p class="section-subtitle">
            Manage and explore all registered players on SportHub.
        </p>


        <div class="player-management-container">


            <!-- ALL PLAYERS -->

            <div class="management-card">

                <div class="management-icon">
                    👥
                </div>

                <h3>
                    All Players
                </h3>

                <p>
                    View all registered players along
                    with their jersey numbers, names,
                    teams and contact information.
                </p>

                <a href="allplayers" class="management-btn">
                    View All Players →
                </a>

            </div>


            <!-- MY PROFILE -->

            <div class="management-card">

                <div class="management-icon">
                    👤
                </div>

                <h3>
                    My Profile
                </h3>

                <p>
                    View your personal player information,
                    team details and account information.
                </p>

                <a href="profile" class="management-btn">
                    View Profile →
                </a>

            </div>


            <!-- TEAM PLAYERS -->

            <div class="management-card">

                <div class="management-icon">
                    🏆
                </div>

                <h3>
                    Teams
                </h3>

                <p>
                    Explore registered players and
                    see the teams associated with
                    each player.
                </p>

                <a href="allplayers" class="management-btn">
                    Explore Players →
                </a>

            </div>


        </div>

    </section>


    <!-- =========================
         SPORTS
         ========================= -->

    <section class="sports" id="sports">

        <h2 class="section-title">
            Explore Sports
        </h2>

        <p class="section-subtitle">
            Discover different sports supported by our platform.
        </p>


        <div class="sports-container">


            <div class="sport-card cricket">

                <h3>
                    🏏 Cricket
                </h3>

            </div>


            <div class="sport-card football">

                <h3>
                    ⚽ Football
                </h3>

            </div>


            <div class="sport-card running">

                <h3>
                    🏃 Running
                </h3>

            </div>


            <div class="sport-card table-tennis">

                <h3>
                    🏓 Table Tennis
                </h3>

            </div>


        </div>

    </section>


    <!-- =========================
         PROFILE CTA
         ========================= -->

    <section class="cta">

        <h2>
            Keep Your Profile Updated
        </h2>

        <p>
            Make sure your player information is
            accurate and up to date.
        </p>

        <a href="profile">
            Open My Profile →
        </a>

    </section>


    <!-- =========================
         FOOTER
         ========================= -->

    <footer>

        <p>
            &copy; 2026
            <span>SportHub</span>.
            All Rights Reserved.
        </p>

        <p style="margin-top: 8px;">
            Secure • Simple • Reliable
        </p>

    </footer>


</body>

</html>