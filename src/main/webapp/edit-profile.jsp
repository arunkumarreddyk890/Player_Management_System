```jsp
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.dc.PlayerDTO.PlayerDTO"%>

<%
    PlayerDTO player = (PlayerDTO) request.getAttribute("player");

    if (player == null) {
        response.sendRedirect("profile");
        return;
    }
%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Edit Profile</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* =========================
           BODY
           ========================= */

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
           TITLE
           ========================= */

        .title {
            color: #1e3a8a;

            font-size: 30px;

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

        /* =========================
           LABEL
           ========================= */

        .label {
            color: #777;

            font-size: 14px;

            font-weight: bold;

            min-width: 140px;
        }

        /* =========================
           INPUT FIELD
           ========================= */

        .input-field {
            width: 60%;

            padding: 11px 12px;

            border: 1px solid #d1d5db;

            border-radius: 8px;

            font-size: 14px;

            color: #222;

            outline: none;

            background-color: white;

            transition: 0.3s;
        }

        .input-field:focus {
            border-color: #2563eb;

            box-shadow:
                0 0 0 3px
                rgba(37, 99, 235, 0.1);
        }

        /* =========================
           READ ONLY PLAYER ID
           ========================= */

        .readonly {
            background-color: #f3f4f6;

            color: #6b7280;

            cursor: not-allowed;
        }

        /* =========================
           PROFILE PHOTO
           ========================= */

        .photo-upload {
            text-align: center;

            margin-top: 25px;

            margin-bottom: 25px;
        }

        .photo-label {
            display: block;

            cursor: pointer;
        }

        .photo-preview {
            width: 100px;
            height: 100px;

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
            font-size: 35px;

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
            margin-top: 8px;

            font-size: 12px;

            color: #777;

            text-align: center;
        }

        /* =========================
           BUTTONS
           ========================= */

        .buttons {
            margin-top: 30px;

            display: flex;

            justify-content: center;

            gap: 15px;
        }

        /* =========================
           SAVE BUTTON
           ========================= */

        .save-btn {
            padding: 12px 30px;

            background: linear-gradient(
                135deg,
                #2563eb,
                #1e40af
            );

            color: white;

            border: none;

            border-radius: 10px;

            font-size: 14px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.3s;
        }

        .save-btn:hover {
            transform: translateY(-2px);

            box-shadow:
                0 8px 20px
                rgba(37, 99, 235, 0.3);
        }

        /* =========================
           CANCEL BUTTON
           ========================= */

        .cancel-btn {
            padding: 12px 30px;

            background: #e5e7eb;

            color: #374151;

            text-decoration: none;

            border-radius: 10px;

            font-size: 14px;

            font-weight: bold;

            transition: 0.3s;
        }

        .cancel-btn:hover {
            background: #d1d5db;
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

                gap: 8px;
            }

            .input-field {
                width: 100%;
            }

            .buttons {
                flex-direction: column;
            }

            .save-btn,
            .cancel-btn {
                width: 100%;

                text-align: center;
            }
        }

    </style>

</head>

<body>

    <div class="profile-card">

        <!-- =========================
             PAGE TITLE
             ========================= -->

        <h1 class="title">
            Edit Profile
        </h1>


        <!-- =========================
             UPDATE FORM
             ========================= -->

        <form action="update-profile"
              method="post"
              enctype="multipart/form-data">


            <div class="details">


                <!-- =========================
                     PLAYER ID
                     READ ONLY
                     ========================= -->

                <div class="detail">

                    <span class="label">
                        Player ID
                    </span>

                    <!-- Hidden ID sent to UpdateServlet -->
					<input
					    type="hidden"
					    name="id"
					    value="<%= player.getId() %>">
					
					<!-- Visible Player ID -->
					<input
					    type="text"
					    name="id"
					    class="input-field readonly"
					    value="<%= player.getId() %>"
					    readonly>

                </div>


                <!-- =========================
                     JERSEY NUMBER
                     ========================= -->

                <div class="detail">

                    <span class="label">
                        Jersey Number
                    </span>

                    <input
                        type="number"
                        name="jersyNo"
                        class="input-field"
                        value="<%= player.getJersyNo() %>"
                        required>

                </div>


                <!-- =========================
                     NAME
                     ========================= -->

                <div class="detail">

                    <span class="label">
                        Name
                    </span>

                    <input
                        type="text"
                        name="name"
                        class="input-field"
                        value="<%= player.getName() %>"
                        required>

                </div>


                <!-- =========================
                     TEAM
                     ========================= -->

                <div class="detail">

                    <span class="label">
                        Team
                    </span>

                    <input
                        type="text"
                        name="team"
                        class="input-field"
                        value="<%= player.getTeam() %>"
                        required>

                </div>


                <!-- =========================
                     EMAIL
                     ========================= -->

                <div class="detail">

                    <span class="label">
                        Email
                    </span>

                    <input
                        type="email"
                        name="email"
                        class="input-field"
                        value="<%= player.getEmail() %>"
                        required>

                </div>


                <!-- =========================
                     PHONE
                     ========================= -->

                <div class="detail">

                    <span class="label">
                        Phone
                    </span>

                    <input
                        type="text"
                        name="phone"
                        class="input-field"
                        value="<%= player.getPhone() %>"
                        required>

                </div>


                <!-- =========================
                     PROFILE PHOTO
                     ========================= -->

                <div class="photo-upload">

                    <label class="photo-label"
                           for="profilePhoto">

                        <div class="photo-preview"
                             id="photoPreview">

                            <!-- Existing profile photo -->

                            <img
                                src="${pageContext.request.contextPath}/profile-image"
                                alt="Profile Photo">

                        </div>

                    </label>


                    <input
                        type="file"
                        id="profilePhoto"
                        name="profilePhoto"
                        accept="image/*">


                    <p class="photo-text">
                        Click to change profile photo
                    </p>

                </div>


            </div>


            <!-- =========================
                 BUTTONS
                 ========================= -->

            <div class="buttons">


                <!-- SAVE -->

                <button
                    type="submit"
                    class="save-btn">

                    Save Changes

                </button>


                <!-- CANCEL -->

                <a
                    href="profile"
                    class="cancel-btn">

                    Cancel

                </a>

            </div>


        </form>

    </div>


    <!-- =========================
         IMAGE PREVIEW JAVASCRIPT
         ========================= -->

    <script>

        const profilePhoto =
            document.getElementById("profilePhoto");

        const photoPreview =
            document.getElementById("photoPreview");


        profilePhoto.addEventListener("change", function () {

            const file = this.files[0];

            if (file) {

                const reader = new FileReader();

                reader.onload = function (event) {

                    photoPreview.innerHTML =
                        '<img src="' +
                        event.target.result +
                        '" alt="Profile Photo">';

                };

                reader.readAsDataURL(file);
            }

        });

    </script>

</body>

</html>
```
