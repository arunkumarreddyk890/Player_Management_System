package com.dc.Servlets;

import java.io.IOException;

import com.dc.PlayerDTO.*;
import com.dc.PlayerDAO.*;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/edit-profile")
public class EditServlet extends HttpServlet
{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
	{
		String p_id=req.getParameter("id");
		if (p_id == null || p_id.isEmpty()) {

            res.sendRedirect("login.jsp");
            return;
        }
		int id=Integer.parseInt(p_id);
		PlayerDAO dao = new PlayerDAO();
		PlayerDTO player=dao.getPlayerById(id);
		if(p_id==null)
		{
			res.sendRedirect("login.jsp");
		}
		req.setAttribute("player", player);

        req.getRequestDispatcher("edit-profile.jsp")
               .forward(req, res);
		
	}

}