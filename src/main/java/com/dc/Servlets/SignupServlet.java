package com.dc.Servlets;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import java.sql.*;

import com.dc.PlayerDAO.*;
import com.dc.PlayerDTO.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.*;
@WebServlet(urlPatterns="/register")
@MultipartConfig(
	    maxFileSize = 5 * 1024 * 1024,
	    maxRequestSize = 10 * 1024 * 1024
	)
public class SignupServlet extends HttpServlet{
	public void service(HttpServletRequest req,HttpServletResponse res) throws IOException, ServletException {
		int id=Integer.parseInt(req.getParameter("id"));
		String name=req.getParameter("name");
		String team=req.getParameter("team");
		int jersyNo=Integer.parseInt(req.getParameter("jersyNo"));
		String email=req.getParameter("email");
		String pass=req.getParameter("pass");
		Long phone=Long.parseLong(req.getParameter("phone"));
		Part photoPart = req.getPart("profilePhoto");

		String photoName = null;

		if (photoPart != null && photoPart.getSize() > 0) {

		    String originalName = photoPart.getSubmittedFileName();

		    String extension = "";

		    int dotIndex = originalName.lastIndexOf(".");
		    if (dotIndex != -1) {
		        extension = originalName.substring(dotIndex);
		    }

		    photoName = id + extension;

//		    /Player_Management_System/src/main/webapp/
		    String uploadPath = /*"/data/images";*/getServletContext().getRealPath("/images");

		    File uploadDir = new File(uploadPath);

		    if (!uploadDir.exists()) {
		        uploadDir.mkdirs();
		    }

		    photoPart.write(uploadPath + File.separator + photoName);
		}
		PlayerDTO players=new PlayerDTO(id,jersyNo,phone,name,team,email,pass,photoName);
		
		
		PlayerDAO player = new PlayerDAO();

		try {

		    player.signupPlayer(players, req, res);

		    HttpSession session = req.getSession();
		    session.setAttribute("email", email);

		} catch (Exception e) {

		    System.out.println("******** CATCH REACHED ********");
		    System.out.println("SQL ERROR: " + e.getMessage());

		}
	}
	
}
