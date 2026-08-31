package com.dc.Servlets;

import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.*;
import java.io.*;
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
	protected void doGet(HttpServletRequest req,HttpServletResponse res)throws IOException {
		HttpSession session=req.getSession();
		if(session!=null) {
			session.invalidate();
			res.sendRedirect("index.jsp");
		}
		
	}
}
