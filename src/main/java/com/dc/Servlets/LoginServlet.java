package com.dc.Servlets;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;

import com.dc.PlayerDAO.PlayerDAO;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
@WebServlet(urlPatterns="/login")
public class LoginServlet extends HttpServlet{
	public void service(HttpServletRequest req,HttpServletResponse res) throws ServletException,IOException{
		String email=req.getParameter("email");
		String pass=req.getParameter("pass");
		
		PlayerDAO player=new PlayerDAO();
		try {
			player.login(email,pass,req,res);
		} catch (SQLException | IOException | ServletException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
}
