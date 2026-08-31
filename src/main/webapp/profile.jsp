<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.dc.PlayerDTO.PlayerDTO"%>

<%
    PlayerDTO player = (PlayerDTO) request.getAttribute("player");

    String profileImage = null;

    if (player != null && player.getProfilePhoto() != null) {
        profileImage = player.getProfilePhoto();
    }
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Profile</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            font-family: Arial, Helvetica, sans-serif;

            background: linear-gradient(
                135deg,
                #eef4ff,
                #dbeafe
            );

            display: flex;
            justify-content: center;
            align-items: center;

            padding: 30px;
        }


        /* =========================
           PROFILE CARD
           ========================= */

        .profile-card {
            position: relative;

            width: 100%;
            max-width: 650px;

            background: white;

            border-radius: 25px;

            padding: 40px;

            box-shadow:
                0 15px 40px
                rgba(0, 0, 0, 0.15);

            text-align: center;
        }


        /* =========================
           EDIT BUTTON
           ========================= */

        .edit-btn {
            position: absolute;

            top: 20px;
            right: 20px;

            width: 42px;
            height: 42px;

            display: flex;
            justify-content: center;
            align-items: center;

            background: #eff6ff;

            color: #2563eb;

            border-radius: 50%;

            text-decoration: none;

            font-size: 20px;

            transition: 0.3s;

            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
        }

        .edit-btn:hover {
            background: #2563eb;
            color: white;

            transform: scale(1.08);
        }


        /* =========================
           PROFILE PHOTO
           ========================= */

        .profile-photo {
            width: 150px;
            height: 150px;

            border-radius: 50%;

            object-fit: cover;

            border: 5px solid #2563eb;

            background-color: #e5e7eb;

            margin-bottom: 15px;
        }


        /* Default photo */

        .default-photo {
            width: 150px;
            height: 150px;

            border-radius: 50%;

            background-color: #dbeafe;

            border: 5px solid #2563eb;

            display: flex;

            justify-content: center;
            align-items: center;

            font-size: 55px;

            margin: 0 auto 15px;
        }


        /* =========================
           NAME
           ========================= */

        .profile-card h1 {
            color: #1e3a8a;

            font-size: 30px;

            margin-bottom: 5px;
        }


        .team {
            color: #777;

            font-size: 15px;

            margin-bottom: 30px;
        }


        /* =========================
           DETAILS
           ========================= */

        .details {
            width: 100%;

            text-align: left;
        }


        .detail {
            display: flex;

            justify-content: space-between;

            align-items: center;

            padding: 16px 10px;

            border-bottom: 1px solid #e5e7eb;
        }


        .detail:last-child {
            border-bottom: none;
        }


        .label {
            color: #777;

            font-size: 14px;

            font-weight: bold;
        }


        .value {
            color: #222;

            font-size: 14px;

            font-weight: 500;
        }


        /* =========================
           BACK BUTTON
           ========================= */

        .back-btn {
            display: inline-block;

            margin-top: 25px;

            padding: 12px 30px;

            background: linear-gradient(
                135deg,
                #2563eb,
                #1e40af
            );

            color: white;

            text-decoration: none;

            border-radius: 10px;

            font-size: 14px;

            font-weight: bold;

            transition: 0.3s;
        }


        .back-btn:hover {
            transform: translateY(-2px);

            box-shadow:
                0 8px 20px
                rgba(37, 99, 235, 0.3);
        }


        /* =========================
           DELETE ACCOUNT
           ========================= */

        .delete-btn {
            display: inline-block;

            margin-top: 15px;

            padding: 12px 25px;

            background: #dc2626;

            color: white;

            border: none;

            border-radius: 10px;

            font-size: 14px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.3s;
        }


        .delete-btn:hover {
            background: #b91c1c;

            transform: translateY(-2px);

            box-shadow:
                0 8px 20px
                rgba(220, 38, 38, 0.3);
        }


        /* =========================
           MOBILE
           ========================= */

        @media (max-width: 500px) {

            body {
                padding: 15px;
            }

            .profile-card {
                padding: 30px 20px;
            }

            .detail {
                flex-direction: column;

                align-items: flex-start;

                gap: 5px;
            }

        }

    </style>

</head>


<body>


<div class="profile-card">


    <!-- =========================
         EDIT ICON
         ========================= -->

    <a href="edit-profile?id=<%= player.getId() %>"
       class="edit-btn"
       title="Edit Profile">

        ✏️

    </a>


    <!-- =========================
         PROFILE PHOTO
         ========================= -->

    <% if (profileImage != null) { %>

        <img
            src="profile-image"
            class="profile-photo"
            alt="Profile Photo">

    <% } else { %>

        <div class="default-photo">

            👤

        </div>

    <% } %>


    <!-- =========================
         NAME
         ========================= -->

    <h1>
        <%= player.getName() %>
    </h1>


    <p class="team">
        <%= player.getTeam() %>
    </p>


    <!-- =========================
         PLAYER DETAILS
         ========================= -->

    <div class="details">


        <!-- ID -->

        <div class="detail">

            <span class="label">
                Player ID
            </span>

            <span class="value">
                <%= player.getId() %>
            </span>

        </div>


        <!-- Jersey Number -->

        <div class="detail">

            <span class="label">
                Jersey Number
            </span>

            <span class="value">
                <%= player.getJersyNo() %>
            </span>

        </div>


        <!-- Name -->

        <div class="detail">

            <span class="label">
                Name
            </span>

            <span class="value">
                <%= player.getName() %>
            </span>

        </div>


        <!-- Team -->

        <div class="detail">

            <span class="label">
                Team
            </span>

            <span class="value">
                <%= player.getTeam() %>
            </span>

        </div>


        <!-- Email -->

        <div class="detail">

            <span class="label">
                Email
            </span>

            <span class="value">
                <%= player.getEmail() %>
            </span>

        </div>


        <!-- Phone -->

        <div class="detail">

            <span class="label">
                Phone
            </span>

            <span class="value">
                <%= player.getPhone() %>
            </span>

        </div>


    </div>


    <!-- =========================
         BACK BUTTON
         ========================= -->

    <a href="home.jsp"
       class="back-btn">

        Back to Home

    </a>


    <!-- =========================
         DELETE ACCOUNT
         ========================= -->

    <br>

    <button
        type="button"
        class="delete-btn"
        onclick="confirmDelete()">

        🗑️ Delete Account

    </button>


</div>


<script>

    function confirmDelete() {

        const result = confirm(
            "Are you sure you want to delete your account?\n\n" +
            "This action cannot be undone."
        );

        if (result) {

            window.location.href =
                "delete-account?id=<%= player.getId() %>";
        }

    }

</script>


</body>

</html>