package com.dc.Servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;

import java.io.IOException;

import com.dc.PlayerDAO.*;
@WebServlet("/delete-account")
public class DeletePlayer extends HttpServlet{
	public void doGet(HttpServletRequest req,HttpServletResponse res) throws IOException {
		int id=Integer.parseInt(req.getParameter("id"));
		int result=0;
		PlayerDAO dao=new PlayerDAO();
		result=dao.deletePlayer(id);
		if(result>0) {
			res.sendRedirect("index.jsp");
		}
	}
}
