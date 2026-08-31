package com.dc.Servlets;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;
import java.io.*;
import com.dc.PlayerDTO.*;
import com.dc.PlayerDAO.*;
@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
                         HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        if (session == null ||
            session.getAttribute("email") == null) {

            res.sendRedirect("login.jsp");
            return;
        }

        String email =
            (String) session.getAttribute("email");

        PlayerDAO dao = new PlayerDAO();

        try {

            PlayerDTO player =
                dao.getPlayerProfile(email);

            if (player == null) {
                res.sendRedirect("login.jsp");
                return;
            }

            req.setAttribute("player", player);

            RequestDispatcher rd =
                req.getRequestDispatcher("profile.jsp");

            rd.forward(req, res);

        } catch (Exception e) {

            e.printStackTrace();

            res.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR
            );
        }
    }
}