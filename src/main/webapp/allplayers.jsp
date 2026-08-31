<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>
<%@ page import="com.dc.PlayerDTO.*" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>All Players - SportHub</title>

<style>

/* =========================
   RESET
   ========================= */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, Helvetica, sans-serif;
}


/* =========================
   BODY
   ========================= */

body {
    min-height: 100vh;
    background: #f4f7fb;
    padding: 40px 20px;
    color: #1e293b;
}


/* =========================
   CONTAINER
   ========================= */

.container {
    max-width: 1200px;
    margin: auto;
    background: white;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
}


/* =========================
   HEADER
   ========================= */

.header {
    text-align: center;
    margin-bottom: 30px;
}

.header-icon {
    width: 65px;
    height: 65px;
    margin: 0 auto 15px;

    display: flex;
    justify-content: center;
    align-items: center;

    border-radius: 50%;

    background: linear-gradient(
        135deg,
        #2563eb,
        #7c3aed
    );

    color: white;
    font-size: 30px;

    box-shadow: 0 8px 20px rgba(37,99,235,0.25);
}

h1 {
    color: #172554;
    margin-bottom: 8px;
}

.description {
    color: #64748b;
    font-size: 14px;
}


/* =========================
   PLAYER COUNT
   ========================= */

.player-count {
    margin-bottom: 20px;

    display: flex;
    justify-content: space-between;
    align-items: center;

    background: #eff6ff;
    padding: 15px 18px;

    border-radius: 10px;
    border: 1px solid #dbeafe;
}

.player-count span:first-child {
    color: #475569;
    font-size: 14px;
}

.count-number {
    font-size: 18px;
    font-weight: bold;
    color: #2563eb;
}


/* =========================
   SEARCH
   ========================= */

.search-container {
    margin-bottom: 25px;
}

.search-box {
    width: 100%;
    padding: 13px 16px;

    border: 2px solid #e2e8f0;
    border-radius: 10px;

    outline: none;
    font-size: 14px;

    transition: 0.3s;
}

.search-box:focus {
    border-color: #2563eb;

    box-shadow:
        0 0 0 4px rgba(37,99,235,0.1);
}


/* =========================
   TABLE
   ========================= */

.table-container {
    width: 100%;
    overflow-x: auto;
    border-radius: 12px;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 850px;
}


/* TABLE HEADER */

th {
    background: linear-gradient(
        135deg,
        #2563eb,
        #1e40af
    );

    color: white;

    padding: 15px 12px;

    text-align: center;

    font-size: 14px;
}


/* TABLE DATA */

td {
    padding: 14px 12px;

    text-align: center;

    border-bottom: 1px solid #e5e7eb;

    color: #374151;

    font-size: 14px;
}


/* ROW */

tbody tr {
    transition: 0.25s;
}

tbody tr:hover {
    background: #eff6ff;
    transform: scale(1.002);
}


/* =========================
   ID
   ========================= */

.id {
    font-weight: bold;
    color: #2563eb;
}


/* =========================
   JERSEY
   ========================= */

.jersey {
    display: inline-flex;

    width: 38px;
    height: 38px;

    justify-content: center;
    align-items: center;

    border-radius: 50%;

    background: #dbeafe;
    color: #1d4ed8;

    font-weight: bold;
}


/* =========================
   NAME
   ========================= */

.name {
    font-weight: bold;
    color: #1e293b;
}


/* =========================
   TEAM
   ========================= */

.team {
    font-weight: bold;
    color: #1e3a8a;
}


/* =========================
   EMAIL
   ========================= */

.email {
    color: #475569;
}


/* =========================
   PHONE
   ========================= */

.phone {
    color: #475569;
}


/* =========================
   EMPTY
   ========================= */

.empty {
    text-align: center;

    padding: 35px;

    color: #64748b;

    font-size: 15px;
}


/* =========================
   BACK BUTTON
   ========================= */

.buttons {
    margin-top: 25px;

    display: flex;
    justify-content: space-between;
    align-items: center;
}

.back-btn {
    display: inline-block;

    padding: 11px 22px;

    background: #2563eb;

    color: white;

    text-decoration: none;

    border-radius: 8px;

    font-weight: bold;

    transition: 0.3s;
}

.back-btn:hover {
    background: #1d4ed8;

    transform: translateY(-2px);

    box-shadow: 0 6px 15px rgba(37,99,235,0.25);
}


/* =========================
   HOME BUTTON
   ========================= */

.home-btn {
    display: inline-block;

    padding: 11px 22px;

    background: #64748b;

    color: white;

    text-decoration: none;

    border-radius: 8px;

    font-weight: bold;

    transition: 0.3s;
}

.home-btn:hover {
    background: #475569;

    transform: translateY(-2px);
}


/* =========================
   RESPONSIVE
   ========================= */

@media (max-width: 700px) {

    body {
        padding: 20px 10px;
    }

    .container {
        padding: 20px 15px;
    }

    .player-count {
        flex-direction: column;
        gap: 8px;
        text-align: center;
    }

    .buttons {
        flex-direction: column;
        gap: 12px;
    }

    .back-btn,
    .home-btn {
        width: 100%;
        text-align: center;
    }

}

</style>

</head>


<body>


<div class="container">


    <!-- =========================
         HEADER
         ========================= -->

    <div class="header">

        <div class="header-icon">
            👥
        </div>

        <h1>
            All Players
        </h1>

        <p class="description">
            View all registered players in SportHub
        </p>

    </div>


    <%

        List<PlayerDTO> players =
            (List<PlayerDTO>) request.getAttribute("players");

    %>


    <!-- =========================
         PLAYER COUNT
         ========================= -->

    <div class="player-count">

        <span>
            Total Registered Players
        </span>

        <span class="count-number">

            <%
                if (players != null) {
                    out.print(players.size());
                } else {
                    out.print("0");
                }
            %>

        </span>

    </div>


    <!-- =========================
         SEARCH
         ========================= -->

    <div class="search-container">

        <input
            type="text"
            id="searchInput"
            class="search-box"
            placeholder="🔍 Search player by name, team, email or phone..."
            onkeyup="searchPlayers()">

    </div>


    <!-- =========================
         TABLE
         ========================= -->

    <div class="table-container">

        <table id="playersTable">

            <thead>

                <tr>

                    <th>
                        ID
                    </th>

                    <th>
                        Jersey No
                    </th>

                    <th>
                        Name
                    </th>

                    <th>
                        Team
                    </th>

                    <th>
                        Email
                    </th>

                    <th>
                        Phone
                    </th>

                </tr>

            </thead>


            <tbody>

            <%

                if (players != null && !players.isEmpty()) {

                    for (PlayerDTO player : players) {

            %>

                <tr>

                    <!-- ID -->

                    <td class="id">

                        <%= player.getId() %>

                    </td>


                    <!-- JERSEY NUMBER -->

                    <td>

                        <span class="jersey">

                            <%= player.getJersyNo() %>

                        </span>

                    </td>


                    <!-- NAME -->

                    <td class="name">

                        <%= player.getName() %>

                    </td>


                    <!-- TEAM -->

                    <td class="team">

                        <%= player.getTeam() %>

                    </td>


                    <!-- EMAIL -->

                    <td class="email">

                        <%= player.getEmail() %>

                    </td>


                    <!-- PHONE -->

                    <td class="phone">

                        <%= player.getPhone() %>

                    </td>

                </tr>


            <%

                    }

                }

                else {

            %>


                <tr>

                    <td
                        colspan="6"
                        class="empty">

                        👥 No players found.

                    </td>

                </tr>


            <%

                }

            %>

            </tbody>

        </table>

    </div>


    <!-- =========================
         BUTTONS
         ========================= -->

    <div class="buttons">

        <a
            href="home.jsp"
            class="home-btn">

            ← Home

        </a>


        <a
            href="allplayers"
            class="back-btn">

            🔄 Refresh Players

        </a>

    </div>


</div>


<!-- =========================
     SEARCH SCRIPT
     ========================= -->

<script>

function searchPlayers() {

    const input =
        document.getElementById("searchInput");

    const filter =
        input.value.toLowerCase();

    const table =
        document.getElementById("playersTable");

    const rows =
        table.getElementsByTagName("tbody")[0]
             .getElementsByTagName("tr");


    for (let i = 0; i < rows.length; i++) {

        const rowText =
            rows[i].innerText.toLowerCase();

        if (rowText.includes(filter)) {

            rows[i].style.display = "";

        } else {

            rows[i].style.display = "none";

        }

    }

}

</script>


</body>

</html>