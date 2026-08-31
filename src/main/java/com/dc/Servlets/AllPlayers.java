package com.dc.Servlets;

import java.io.IOException;
import java.sql.SQLException;

import com.dc.PlayerDAO.PlayerDAO;
import com.dc.PlayerDTO.PlayerDTO;

import java.util.*;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/allplayers")
public class AllPlayers extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		PlayerDAO dao=new PlayerDAO();
		List<PlayerDTO> player=null;
		try {
			player = dao.getAllPlayers();
			RequestDispatcher rd=req.getRequestDispatcher("allplayers.jsp");
			req.setAttribute("players",player);
			rd.forward(req, resp);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}
}
