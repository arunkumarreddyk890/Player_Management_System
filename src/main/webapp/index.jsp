<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Index Page</title>


    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }


        body {

            font-family: Arial, Helvetica, sans-serif;

            background: #f5f7fb;

            color: #222;

        }


        /* =========================
           NAVBAR
           ========================= */

        nav {

            width: 100%;

            height: 70px;

            display: flex;

            justify-content: space-between;

            align-items: center;

            padding: 0 7%;

            background: white;

            box-shadow: 0 3px 15px rgba(0, 0, 0, 0.08);

            position: sticky;

            top: 0;

            z-index: 100;

        }


        .logo {

            font-size: 24px;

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

            color: #333;

            font-size: 14px;

            font-weight: 600;

            transition: 0.3s;

        }


        nav ul li a:hover {

            color: #2563eb;

        }


        /* Login/Register buttons */

        .nav-btn {

            padding: 9px 18px;

            border-radius: 8px;

            color: white !important;

            background: linear-gradient(
                135deg,
                #2563eb,
                #4f46e5
            );

        }


        .register-btn {

            background: linear-gradient(
                135deg,
                #7c3aed,
                #9333ea
            );

        }


        /* =========================
           HERO SECTION
           ========================= */

        .hero {

            min-height: 520px;

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 70px 8%;

            background: linear-gradient(
                135deg,
                #eff6ff,
                #eef2ff,
                #f5f3ff
            );

            overflow: hidden;

        }


        .hero-content {

            width: 50%;

        }


        .hero-content .tag {

            display: inline-block;

            padding: 7px 15px;

            border-radius: 20px;

            background: #dbeafe;

            color: #2563eb;

            font-size: 13px;

            font-weight: bold;

            margin-bottom: 18px;

        }


        .hero-content h1 {

            font-size: 52px;

            line-height: 1.1;

            color: #172554;

            margin-bottom: 20px;

        }


        .hero-content h1 span {

            color: #2563eb;

        }


        .hero-content p {

            color: #64748b;

            font-size: 17px;

            line-height: 1.7;

            max-width: 550px;

            margin-bottom: 30px;

        }


        /* Hero Buttons */

        .hero-buttons {

            display: flex;

            gap: 15px;

        }


        .primary-btn {

            padding: 14px 28px;

            border-radius: 10px;

            background: linear-gradient(
                135deg,
                #2563eb,
                #4f46e5
            );

            color: white;

            text-decoration: none;

            font-weight: bold;

            box-shadow: 0 8px 20px rgba(
                37,
                99,
                235,
                0.25
            );

            transition: 0.3s;

        }


        .primary-btn:hover {

            transform: translateY(-3px);

        }


        .secondary-btn {

            padding: 14px 28px;

            border-radius: 10px;

            border: 1px solid #cbd5e1;

            color: #334155;

            text-decoration: none;

            font-weight: bold;

            background: white;

            transition: 0.3s;

        }


        .secondary-btn:hover {

            border-color: #2563eb;

            color: #2563eb;

        }


        /* Hero Image */

        .hero-image {

            width: 45%;

            height: 370px;

            border-radius: 25px;

            background-image: url(
                "https://images.unsplash.com/photo-1461896836934-ffe607ba8211?auto=format&fit=crop&w=900&q=80"
            );

            background-size: cover;

            background-position: center;

            box-shadow: 0 20px 40px rgba(
                0,
                0,
                0,
                0.15
            );

            position: relative;

            overflow: hidden;

        }


        .hero-image::after {

            content: "";

            position: absolute;

            inset: 0;

            background: linear-gradient(
                to top,
                rgba(30, 41, 59, 0.55),
                transparent
            );

        }


        /* =========================
           STATISTICS
           ========================= */

        .stats {

            display: grid;

            grid-template-columns: repeat(4, 1fr);

            gap: 20px;

            padding: 50px 8%;

            background: white;

        }


        .stat-card {

            text-align: center;

            padding: 25px;

            border-radius: 15px;

            background: #f8fafc;

            transition: 0.3s;

        }


        .stat-card:hover {

            transform: translateY(-5px);

            box-shadow: 0 10px 25px rgba(
                0,
                0,
                0,
                0.08
            );

        }


        .stat-card h2 {

            font-size: 30px;

            color: #2563eb;

            margin-bottom: 5px;

        }


        .stat-card p {

            color: #64748b;

            font-size: 14px;

        }


        /* =========================
           FEATURES
           ========================= */

        .features {

            padding: 70px 8%;

            background: #f8fafc;

            text-align: center;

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


        .feature-container {

            display: grid;

            grid-template-columns: repeat(3, 1fr);

            gap: 25px;

        }


        .feature-card {

            background: white;

            padding: 35px 25px;

            border-radius: 18px;

            text-align: left;

            border: 1px solid #e2e8f0;

            transition: 0.3s;

        }


        .feature-card:hover {

            transform: translateY(-7px);

            box-shadow: 0 15px 35px rgba(
                0,
                0,
                0,
                0.08
            );

        }


        .feature-icon {

            width: 55px;

            height: 55px;

            border-radius: 14px;

            display: flex;

            justify-content: center;

            align-items: center;

            font-size: 25px;

            background: #dbeafe;

            margin-bottom: 20px;

        }


        .feature-card h3 {

            color: #1e293b;

            margin-bottom: 10px;

        }


        .feature-card p {

            color: #64748b;

            font-size: 14px;

            line-height: 1.6;

        }


        /* =========================
           SPORTS SECTION
           ========================= */

        .sports {

            padding: 70px 8%;

            background: white;

            text-align: center;

        }


        .sports-container {

            display: grid;

            grid-template-columns: repeat(4, 1fr);

            gap: 20px;

            margin-top: 35px;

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
           CTA
           ========================= */

        .cta {

            margin: 60px 8%;

            padding: 60px;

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

            font-size: 32px;

            margin-bottom: 12px;

        }


        .cta p {

            margin-bottom: 25px;

            color: #e0e7ff;

        }


        .cta a {

            display: inline-block;

            padding: 13px 30px;

            border-radius: 10px;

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

            padding: 30px;

            background: #0f172a;

            color: #94a3b8;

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

            nav {

                padding: 0 4%;

            }


            nav ul {

                gap: 12px;

            }


            .hero {

                flex-direction: column;

                gap: 40px;

            }


            .hero-content {

                width: 100%;

                text-align: center;

            }


            .hero-content p {

                margin-left: auto;

                margin-right: auto;

            }


            .hero-buttons {

                justify-content: center;

            }


            .hero-image {

                width: 100%;

            }


            .stats {

                grid-template-columns: repeat(2, 1fr);

            }


            .feature-container {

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


            .hero-content h1 {

                font-size: 38px;

            }


            .hero-image {

                height: 280px;

            }


            .stats {

                grid-template-columns: 1fr 1fr;

                padding: 40px 5%;

            }


            .feature-container {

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
                <a href="login.jsp" target="_blank">Home</a>
            </li>

            <li>
                <a href="login.jsp" target="_blank">Profile</a>
            </li>

            <li>
                <a href="login.jsp" class="nav-btn" target="_blank">
                    Login
                </a>
            </li>

            <li>
                <a href="Signup.jsp"
                   class="nav-btn register-btn" target="_blank">
                    Register
                </a>
            </li>

        </ul>

    </nav>


    <!-- =========================
         HERO
         ========================= -->

    <section class="hero">


        <div class="hero-content">

            <span class="tag">
                🏆 PLAYER MANAGEMENT PLATFORM
            </span>


            <h1>

                Manage Your

                <span>Players.</span>

                Build Your Team.

            </h1>


            <p>

                A simple and powerful platform to manage
                player information, profiles and team
                activities in one place.

            </p>


            <div class="hero-buttons">

                <a href="Signup.jsp"
                   class="primary-btn">

                    Get Started →

                </a>


                <a href="login.jsp"
                   class="secondary-btn">

                    Explore Platform

                </a>

            </div>

        </div>


        <div class="hero-image"></div>


    </section>


    <!-- =========================
         STATISTICS
         ========================= -->

    <section class="stats">


        <div class="stat-card">

            <h2>100+</h2>

            <p>Players Managed</p>

        </div>


        <div class="stat-card">

            <h2>20+</h2>

            <p>Teams</p>

        </div>


        <div class="stat-card">

            <h2>8+</h2>

            <p>Sports</p>

        </div>


        <div class="stat-card">

            <h2>24/7</h2>

            <p>Access</p>

        </div>


    </section>


    <!-- =========================
         FEATURES
         ========================= -->

    <section class="features">


        <h2 class="section-title">

            Everything You Need

        </h2>


        <p class="section-subtitle">

            Manage your sports activities with ease.

        </p>


        <div class="feature-container">


            <div class="feature-card">

                <div class="feature-icon">
                    👤
                </div>

                <h3>
                    Player Management
                </h3>

                <p>

                    Store and manage player information,
                    jersey numbers, teams and contact
                    details easily.

                </p>

            </div>


            <div class="feature-card">

                <div class="feature-icon">
                    🔐
                </div>

                <h3>
                    Secure Login
                </h3>

                <p>

                    Secure authentication allows registered
                    users to access their accounts safely.

                </p>

            </div>


            <div class="feature-card">

                <div class="feature-icon">
                    📋
                </div>

                <h3>
                    Profile Management
                </h3>

                <p>

                    View and manage your player profile
                    information from one convenient place.

                </p>

            </div>


        </div>

    </section>


    <!-- =========================
         SPORTS
         ========================= -->

    <section class="sports">


        <h2 class="section-title">

            Supported Sports

        </h2>


        <p class="section-subtitle">

            Manage players across different sports.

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
         CALL TO ACTION
         ========================= -->

    <section class="cta">


        <h2>

            Ready to Join?

        </h2>


        <p>

            Create your player account and get started today.

        </p>


        <a href="Signup.jsp">

            Create Account →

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

    </footer>


</body>

</html>