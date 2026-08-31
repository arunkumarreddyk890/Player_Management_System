<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Player Registration</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            font-family: Arial, Helvetica, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px;
            background: linear-gradient(135deg, #eef4ff, #dbeafe);
        }

        .container {
            width: 100%;
            max-width: 1000px;
            display: flex;
            background: white;
            border-radius: 25px;
            overflow: hidden;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
        }

        /* =========================
           LEFT SPORTS IMAGE SECTION
           ========================= */

        .image-section {
            width: 50%;
            min-height: 600px;
            position: relative;
            overflow: hidden;
        }

        .slide {
            position: absolute;
            width: 100%;
            height: 100%;
            object-fit: cover;
            opacity: 0;
            transition: opacity 1s ease-in-out;
        }

        .slide.active {
            opacity: 1;
        }

        .image-section::after {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(
                to top,
                rgba(0, 0, 0, 0.75),
                rgba(0, 0, 0, 0.05)
            );
        }

        .image-content {
            position: absolute;
            z-index: 2;
            bottom: 40px;
            left: 40px;
            color: white;
        }

        .image-content h1 {
            font-size: 38px;
            margin-bottom: 10px;
        }

        .image-content p {
            font-size: 15px;
            line-height: 1.6;
        }

        /* =========================
           RIGHT SIGNUP SECTION
           ========================= */

        .signup-section {
            width: 50%;
            padding: 40px 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .signup-section h2 {
            font-size: 30px;
            color: #1e3a8a;
            margin-bottom: 7px;
        }

        .subtitle {
            color: #777;
            font-size: 14px;
            margin-bottom: 15px;
        }

        /* =========================
           ERROR MESSAGE
           ========================= */

        .error-message {
            color: #dc2626;
            background: #fee2e2;
            border: 1px solid #fca5a5;
            padding: 10px;
            border-radius: 8px;
            text-align: center;
            font-size: 13px;
            font-weight: bold;
            margin-bottom: 15px;
        }

        /* =========================
           FORM
           ========================= */

        form {
            width: 100%;
        }

        .row {
            display: flex;
            gap: 15px;
        }

        .row .form-group {
            width: 50%;
        }

        .form-group {
            margin-bottom: 14px;
        }

        .form-group label {
            display: block;
            color: #333;
            font-size: 13px;
            font-weight: bold;
            margin-bottom: 6px;
        }

        .required {
            color: red;
        }

        /* =========================
           INPUTS
           ========================= */

        .form-group input {
            width: 100%;
            height: 40px;
            padding: 0 12px;
            border: 1px solid #d5dbe7;
            border-radius: 9px;
            background-color: #f8fafc;
            outline: none;
            font-size: 14px;
            transition: 0.3s;
        }

        .form-group input:focus {
            background-color: white;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
        }

        /* =========================
           REGISTER BUTTON
           ========================= */

        .register-btn {
            width: 100%;
            height: 45px;
            margin-top: 5px;
            border: none;
            border-radius: 9px;
            background: linear-gradient(
                135deg,
                #2563eb,
                #1e40af
            );
            color: white;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .register-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.3);
        }

        /* =========================
           LOGIN
           ========================= */

        .login-text {
            text-align: center;
            margin-top: 18px;
            font-size: 13px;
            color: #777;
        }

        .login-text a {
            color: #2563eb;
            font-weight: bold;
            text-decoration: none;
        }

        .login-text a:hover {
            text-decoration: underline;
        }

        /* =========================
           PROFILE PHOTO
           ========================= */

        .photo-upload {
            text-align: center;
            margin-bottom: 16px;
        }

        .photo-label {
            display: block;
            cursor: pointer;
        }

        .photo-preview {
            width: 75px;
            height: 75px;
            margin: 0 auto;
            border-radius: 50%;
            border: 2px dashed #2563eb;
            background: #eff6ff;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
            transition: 0.3s;
        }

        .photo-preview:hover {
            background: #dbeafe;
            transform: scale(1.05);
        }

        .photo-preview span {
            font-size: 30px;
            font-weight: bold;
            color: #2563eb;
        }

        .photo-preview img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        #profilePhoto {
            display: none;
        }

        .photo-text {
            margin-top: 7px;
            font-size: 12px;
            color: #777;
        }

        /* =========================
           MOBILE
           ========================= */

        @media (max-width: 750px) {

            body {
                padding: 15px;
            }

            .container {
                flex-direction: column;
            }

            .image-section {
                width: 100%;
                min-height: 250px;
                height: 250px;
            }

            .signup-section {
                width: 100%;
                padding: 30px 25px;
            }

            .image-content h1 {
                font-size: 28px;
            }
        }

        @media (max-width: 500px) {

            .row {
                flex-direction: column;
                gap: 0;
            }

            .row .form-group {
                width: 100%;
            }

            .image-section {
                height: 200px;
            }
        }

    </style>

</head>


<body>


<div class="container">


    <!-- =================================
         LEFT SIDE - SPORTS SLIDER
         ================================= -->

    <div class="image-section">


        <!-- Cricket -->

        <img class="slide active"
             src="https://images.unsplash.com/photo-1531415074968-036ba1b575da?auto=format&fit=crop&w=900&q=80"
             alt="Cricket">


        <!-- Football -->

        <img class="slide"
             src="https://images.unsplash.com/photo-1579952363873-27f3bade9f55?auto=format&fit=crop&w=900&q=80"
             alt="Football">


        <!-- Rugby -->

        <img class="slide"
             src="https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?auto=format&fit=crop&w=900&q=80"
             alt="Rugby">


        <!-- Hockey -->

        <img class="slide"
             src="https://images.unsplash.com/photo-1580748141549-71748dbe0bdc?auto=format&fit=crop&w=900&q=80"
             alt="Hockey">


        <!-- Running -->

        <img class="slide"
             src="https://images.unsplash.com/photo-1552674605-db6ffd4facb5?auto=format&fit=crop&w=900&q=80"
             alt="Running">


        <!-- Kabaddi -->

        <img class="slide"
             src="https://images.unsplash.com/photo-1461896836934-ffe607ba8211?auto=format&fit=crop&w=900&q=80"
             alt="Kabaddi">


        <!-- Kho Kho -->

        <img class="slide"
             src="https://images.unsplash.com/photo-1538805060514-97d9cc17730c?auto=format&fit=crop&w=900&q=80"
             alt="Kho Kho">


        <!-- Table Tennis -->

        <img class="slide"
             src="https://images.unsplash.com/photo-1534158914592-062992fbe900?auto=format&fit=crop&w=900&q=80"
             alt="Table Tennis">


        <!-- Text -->

        <div class="image-content">

            <h1>Join The Team</h1>

            <p>
                Cricket • Football • Rugby • Hockey
                <br>
                Running • Kabaddi • Kho-Kho • Table Tennis
            </p>

        </div>

    </div>


    <!-- =================================
         RIGHT SIDE - SIGNUP FORM
         ================================= -->

    <div class="signup-section">


        <h2>Create Account</h2>


        <p class="subtitle">
            Register your player details below
        </p>


        <!-- =================================
             ERROR MESSAGE

             This box appears ONLY when
             SignupServlet sends "message".
             ================================= -->

        <%
            String message = (String) request.getAttribute("message");

            if (message != null && !message.trim().isEmpty()) {
        %>

            <div class="error-message">
                <%= message %>
            </div>

        <%
            }
        %>


        <!-- =================================
             SIGNUP FORM
             ================================= -->

        <form action="register"
              method="post"
              enctype="multipart/form-data">


            <!-- ID + Jersey -->

            <div class="row">


                <div class="form-group">

                    <label>
                        ID
                        <span class="required">*</span>
                    </label>

                    <input type="text"
                           name="id"
                           autofocus
                           required>

                </div>


                <div class="form-group">

                    <label>
                        Jersey No
                        <span class="required">*</span>
                    </label>

                    <input type="text"
                           name="jersyNo"
                           required>

                </div>

            </div>


            <!-- Name -->

            <div class="form-group">

                <label>
                    Name
                    <span class="required">*</span>
                </label>

                <input type="text"
                       name="name"
                       required>

            </div>


            <!-- Team -->

            <div class="form-group">

                <label>
                    Team
                    <span class="required">*</span>
                </label>

                <input type="text"
                       name="team"
                       required>

            </div>


            <!-- Email + Phone -->

            <div class="row">


                <div class="form-group">

                    <label>
                        Email
                        <span class="required">*</span>
                    </label>

                    <input type="email"
                           name="email"
                           required>

                </div>


                <div class="form-group">

                    <label>
                        Phone
                        <span class="required">*</span>
                    </label>

                    <input type="tel"
                           name="phone"
                           required>

                </div>

            </div>


            <!-- Password -->

            <div class="form-group">

                <label>
                    Password
                    <span class="required">*</span>
                </label>

                <input type="password"
                       name="pass"
                       required>

            </div>


            <!-- PROFILE PHOTO -->

            <div class="photo-upload">


                <label class="photo-label"
                       for="profilePhoto">


                    <div class="photo-preview"
                         id="photoPreview">

                        <span>+</span>

                    </div>


                </label>


                <input type="file"
                       id="profilePhoto"
                       name="profilePhoto"
                       accept="image/*"
                       required>


                <p class="photo-text">
                    Upload Profile Photo
                </p>

            </div>


            <!-- REGISTER BUTTON -->

            <button type="submit"
                    class="register-btn">

                Create Account

            </button>


            <!-- LOGIN -->

            <p class="login-text">

                Already have an account?

                <a href="login.jsp">
                    Login
                </a>

                here

            </p>


        </form>

    </div>

</div>


<!-- =================================
     IMAGE SLIDER JAVASCRIPT
     ================================= -->

<script>

    let slides = document.querySelectorAll(".slide");

    let currentSlide = 0;


    setInterval(function () {

        slides[currentSlide].classList.remove("active");

        currentSlide++;

        if (currentSlide >= slides.length) {
            currentSlide = 0;
        }

        slides[currentSlide].classList.add("active");

    }, 3000);

</script>


<!-- =================================
     PROFILE PHOTO PREVIEW
     ================================= -->

<script>

    const profilePhoto =
        document.getElementById("profilePhoto");

    const photoPreview =
        document.getElementById("photoPreview");


    profilePhoto.addEventListener("change", function () {

        const file = this.files[0];


        if (file) {

            if (!file.type.startsWith("image/")) {

                alert("Please select an image file.");

                this.value = "";

                return;
            }


            const reader = new FileReader();


            reader.onload = function (e) {

                photoPreview.innerHTML =
                    '<img src="' +
                    e.target.result +
                    '" alt="Profile Photo">';

            };


            reader.readAsDataURL(file);

        }

    });

</script>


</body>

</html>