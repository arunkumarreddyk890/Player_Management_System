package com.dc.Servlets;

import java.io.*;
import java.sql.*;

import com.dc.Util.JDBC_Connection;

import jakarta.servlet.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/profile-image")
public class ProfileImageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                          HttpServletResponse res)
            throws ServletException, IOException {

        // 1. Get current session
        HttpSession session = req.getSession(false);

        if (session == null) {
            res.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        // 2. Get logged-in user's ID
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            res.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            // 3. Connect to database
            conn = JDBC_Connection.getConnection();

            // 4. Get image filename from database
            String query =
                    "SELECT profile_photo FROM player WHERE id = ?";

            ps = conn.prepareStatement(query);

            ps.setInt(1, userId);

            rs = ps.executeQuery();

            if (rs.next()) {

                String imageName = rs.getString("profile_photo");

                if (imageName == null || imageName.isEmpty()) {
                    res.sendError(HttpServletResponse.SC_NOT_FOUND);
                    return;
                }
                String imageFolder =/*"/data/images";*/getServletContext().getRealPath("/images");
                // 5. Create actual image path
                File imageFile =
                        new File(imageFolder, imageName);

                // 6. Check image exists
                if (!imageFile.exists()) {
                    res.sendError(HttpServletResponse.SC_NOT_FOUND);
                    return;
                }

                // 7. Set image type
                String contentType =
                        getServletContext().getMimeType(imageFile.getName());

                if (contentType == null) {
                    contentType = "application/octet-stream";
                }

                res.setContentType(contentType);
                res.setContentLengthLong(imageFile.length());

                // 8. Read image
                FileInputStream input =
                        new FileInputStream(imageFile);

                OutputStream output =
                        res.getOutputStream();

                byte[] buffer = new byte[8192];

                int bytesRead;

                while ((bytesRead = input.read(buffer)) != -1) {
                    output.write(buffer, 0, bytesRead);
                }

                input.close();
                output.close();
            }

        } catch (Exception e) {

            e.printStackTrace();

            res.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR
            );

        } finally {

            try {
                if (rs != null)
                    rs.close();

                if (ps != null)
                    ps.close();

                if (conn != null)
                    conn.close();

            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}