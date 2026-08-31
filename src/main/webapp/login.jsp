<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Login</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        .error {
		    color: red;
		    font-size: 13px;
		    margin-top: 6px;
		    text-align: left;
		}


        /* Body */

        body {
            font-family: Arial, Helvetica, sans-serif;

            min-height: 100vh;

            display: flex;

            justify-content: center;

            align-items: center;

            background: linear-gradient(120deg, #e0f7fa, #bbdefb);

            padding: 20px;
        }


        /* Login Card */

        .login-container {
            width: 400px;

            background-color: white;

            padding: 40px;

            border-radius: 25px;

            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);

            text-align: center;

            animation: appear 0.6s ease;
        }


        /* Card Animation */

        @keyframes appear {

            from {
                opacity: 0;

                transform: scale(0.9);
            }

            to {
                opacity: 1;

                transform: scale(1);
            }

        }


        /* Login Icon */

        .login-icon {
            width: 80px;

            height: 80px;

            margin: 0 auto 20px;

            border-radius: 50%;

            display: flex;

            justify-content: center;

            align-items: center;

            background: linear-gradient(135deg, #2196f3, #1565c0);

            color: white;

            font-size: 35px;

            box-shadow: 0 8px 20px rgba(33, 150, 243, 0.3);
        }


        /* Heading */

        .login-container h1 {
            font-size: 30px;

            color: #1565c0;

            margin-bottom: 8px;
        }


        /* Subtitle */

        .login-subtitle {
            color: #777;

            font-size: 14px;

            margin-bottom: 30px;
        }


        /* Message */

        .message {
            margin-bottom: 18px;
        }


        .message h1 {
            font-size: 15px;

            color: green !important;
        }


        .message h3 {
            font-size: 14px;

            color: red !important;
        }


        /* Form */

        form {
            text-align: left;
        }


        /* Form Group */

        .form-group {
            margin-bottom: 20px;
        }


        /* Label */

        .form-group label {
            display: block;

            margin-bottom: 8px;

            color: #333;

            font-size: 14px;

            font-weight: bold;
        }


        /* Required Star */

        .required {
            color: red;
        }


        /* Input */

        .form-group input {
            width: 100%;

            height: 48px;

            padding: 0 15px;

            border: 1px solid #d6d6d6;

            border-radius: 12px;

            background-color: #f7f9fc;

            font-size: 14px;

            outline: none;

            transition: 0.3s;
        }


        /* Input Focus */

        .form-group input:focus {
            background-color: white;

            border-color: #2196f3;

            box-shadow: 0 0 0 3px rgba(33, 150, 243, 0.12);
        }


        /* Login Button */

        .login-btn {
            width: 100%;

            height: 50px;

            border: none;

            border-radius: 12px;

            background: linear-gradient(135deg, #2196f3, #1565c0);

            color: white;

            font-size: 16px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.3s;

            margin-top: 5px;
        }


        /* Button Hover */

        .login-btn:hover {
            transform: translateY(-2px);

            box-shadow: 0 8px 20px rgba(21, 101, 192, 0.3);
        }


        /* Bottom Text */

        .signup-text {
            margin-top: 25px;

            font-size: 14px;

            color: #777;

            text-align: center;
        }


        /* Signup Link */

        .signup-text a {
            color: #1565c0;

            font-weight: bold;

            text-decoration: none;

            margin-left: 4px;
        }


        .signup-text a:hover {
            text-decoration: underline;
        }


        /* Mobile */

        @media (max-width: 500px) {

            .login-container {
                width: 100%;

                padding: 30px 25px;
            }

        }

    </style>

</head>


<body>


    <div class="login-container">


        <!-- Login Icon -->

        <div class="login-icon">
            🔐
        </div>


        <!-- Heading -->

        <h1>Login</h1>


        <p class="login-subtitle">
            Welcome back! Please login to your account.
        </p>


        <!-- Login Form -->

        <form action="login" method="post">


            <!-- Email -->

            <div class="form-group">

                <label>
                    Enter Email
                    <span class="required">*</span>
                </label>

                <input type="email"
                       name="email"
                       autofocus
                       required>
				<p class="error">${emailError}</p>
            </div>


            <!-- Password -->

            <div class="form-group">

                <label>
                    Enter Password
                    <span class="required">*</span>
                </label>

                <input type="password"
                       name="pass"
                       required>
				<p class="error">${passwordError}</p>
            </div>


            <!-- Login Button -->

            <button class="login-btn"
                    type="submit">

                Login

            </button>


            <!-- Signup -->

            <p class="signup-text">

                Don't have an account?

                <a href="Signup.jsp" target="_blank">
                    Create account
                </a>

            </p>


        </form>


    </div>


    <!-- Message -->

    


</body>

</html>