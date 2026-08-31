package com.dc.Servlets;

import jakarta.servlet.annotation.*;
import com.dc.PlayerDAO.*;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.*;
@WebServlet("/update-profile")
@MultipartConfig(
	    maxFileSize = 5 * 1024 * 1024,
	    maxRequestSize = 10 * 1024 * 1024
	)
public class UpdateServlet extends HttpServlet {
	public void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException {
		int id=Integer.parseInt(req.getParameter("id"));
		int j_no=Integer.parseInt(req.getParameter("jersyNo"));
		String name=req.getParameter("name");
		String team=req.getParameter("team");
		String email=req.getParameter("email");
		Long phone=Long.parseLong(req.getParameter("phone"));
		// Get uploaded profile image
        Part photoPart = req.getPart("profilePhoto");

        String photoName = null;

        // Check whether a new image was selected
        if (photoPart != null && photoPart.getSize() > 0) {

            String originalName = photoPart.getSubmittedFileName();

            String extension = "";

            int dotIndex = originalName.lastIndexOf(".");

            if (dotIndex != -1) {
                extension = originalName.substring(dotIndex);
            }

            // Example: 10.jpg
            photoName = id + extension;

            // Get images folder path
            String uploadPath =
                    getServletContext().getRealPath("/images");

            File uploadDir = new File(uploadPath);

            // Create images folder if it doesn't exist
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            // Save new image
            photoPart.write(
                    uploadPath + File.separator + photoName
            );
        }

        // DAO object
        PlayerDAO dao = new PlayerDAO();

        int result;

        // If new image is selected
        if (photoName != null) {

            result = dao.updatePlayer(
                    id,
                    j_no,
                    name,
                    team,
                    email,
                    phone,
                    photoName
            );

        } else {

            // If no new image is selected
            result = dao.updatePlayer(
                    id,
                    j_no,
                    name,
                    team,
                    email,
                    phone
            );
        }

        // Check update result
        
		if(result>0) {
			res.sendRedirect("profile");
		}
	}
}
