package com.dc.PlayerDAO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import com.dc.PlayerDTO.*;
import com.dc.Util.*;
import com.dc.Util.JDBC_Connection;



public class PlayerDAO {
	
	public void signupPlayer(PlayerDTO player,HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		
		try {
		Connection conn=JDBC_Connection.getConnection();
		PrintWriter out=res.getWriter();
		//String query="insert into player values(?,?,?,?,?,?,?,?)";
		
		String pass=BCrypt.hashpw(player.getPassword(), BCrypt.gensalt());
		//PreparedStatement ps=conn.prepareStatement(query);
		CallableStatement cs=conn.prepareCall("{call add_player(?,?,?,?,?,?,?,?)}");
		cs.setInt(1, player.getId());
		cs.setInt(2, player.getJersyNo());
		cs.setString(3, player.getName());
		cs.setString(4, player.getTeam());
		cs.setString(5, player.getEmail());
		cs.setLong(6, player.getPhone());
		cs.setString(7,pass);
		if (player.getProfilePhoto() != null) {
		    cs.setString(8, player.getProfilePhoto());
		} else {
			 cs.setNull(8, Types.VARCHAR);
		}
		
		int rows=cs.executeUpdate();
		if(rows>0) {
			HttpSession session = req.getSession();

		    session.setAttribute("userId", player.getId());
		    session.setAttribute("email", player.getEmail());

		    // Go directly to home page
		    res.sendRedirect("home.jsp");
		}
		
		cs.close();
		conn.close();
		
		}
		catch(Exception e) {
			String errorMessage = e.getMessage();

		    if (errorMessage != null) {

		        // Duplicate Email
		        if (errorMessage.contains("Duplicate entry")
		                && errorMessage.contains("player.email")) {

		            req.setAttribute("message",
		                    "Email is already present.");

		        }

		        // Duplicate ID
		        else if (errorMessage.contains("Duplicate entry")
		                && errorMessage.contains("PRIMARY")) {

		            req.setAttribute("message",
		                    "Player ID is already present.");

		        }

		        else {

		            req.setAttribute("message",
		                    "Registration failed.");
		        }

		    } else {

		        req.setAttribute("message",
		                "Registration failed.");
		    }

		    req.getRequestDispatcher("Signup.jsp")
		       .forward(req, res);

		} 
		
	}
	public void login(String email,String pass,HttpServletRequest req,HttpServletResponse res)throws SQLException,IOException, ServletException {
		PrintWriter out=res.getWriter();
		Connection conn=JDBC_Connection.getConnection();
		String query="select id,password from player where email=?";
		
		PreparedStatement ps=conn.prepareStatement(query);
		ps.setString(1, email);
		ResultSet rs=ps.executeQuery();
		if (rs.next()) {

		    int userId = rs.getInt("id");

		    String password = rs.getString("password");

		    if (BCrypt.checkpw(pass, password)) {

		        HttpSession session = req.getSession();

		        session.setAttribute("userId", userId);
		        session.setAttribute("email", email);

		        res.sendRedirect("home.jsp");
		    }
			else {
				req.setAttribute("passwordError", "Incorrect password");
	            req.setAttribute("email", email);

	            RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
	            rd.forward(req, res);
			}
			
			
		}
		else {
			req.setAttribute("emailError", "Email not found");
	        req.setAttribute("email", email);

	        RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
	        rd.forward(req, res);
		}
		
		ps.close();
		conn.close();
	}
	public PlayerDTO getPlayerProfile(String email) throws SQLException {

	    Connection conn = JDBC_Connection.getConnection();

	    String query = """
	        SELECT id, jersyno, name, team, email, phone, profile_photo
	        FROM player
	        WHERE email = ?
	        """;

	    PreparedStatement ps = conn.prepareStatement(query);
	    ps.setString(1, email);

	    ResultSet rs = ps.executeQuery();

	    PlayerDTO player = null;

	    if (rs.next()) {

	        player = new PlayerDTO();

	        player.setId(rs.getInt("id"));
	        player.setJersyNo(rs.getInt("jersyno"));
	        player.setName(rs.getString("name"));
	        player.setTeam(rs.getString("team"));
	        player.setEmail(rs.getString("email"));
	        player.setPhone(rs.getLong("phone"));

	        player.setProfilePhoto(
	        	rs.getString("profile_photo")
	        );
	    }

	    rs.close();
	    ps.close();
	    conn.close();

	    return player;
	}
	
	public List<PlayerDTO> getAllPlayers() throws SQLException {

	    List<PlayerDTO> list = new ArrayList<>();

	    String query = "SELECT id, jersyno, name, team, email, phone FROM player";

	    try (
	        Connection conn = JDBC_Connection.getConnection();
	        PreparedStatement ps = conn.prepareStatement(query);
	        ResultSet rs = ps.executeQuery()
	    ) {

	        while (rs.next()) {

	            PlayerDTO player = new PlayerDTO(
	                rs.getInt("id"),
	                rs.getInt("jersyno"),
	                rs.getString("name"),
	                rs.getString("team"),
	                rs.getString("email"),
	                rs.getLong("phone")
	            );

	            list.add(player);
	        }
	    }

	    return list;
	}
	public  PlayerDTO getPlayerById(int id) {
		PlayerDTO player=new PlayerDTO();
		String query="select * from player where Id=?";
		
		PreparedStatement pstmt =null;
		ResultSet res = null;
		
		try {
			Connection con =JDBC_Connection.getConnection();
			pstmt=con.prepareStatement(query);
			pstmt.setInt(1, id);
			res=pstmt.executeQuery();
			while(res.next())
			{
				player.setId(res.getInt(1));
				player.setJersyNo(res.getInt(2));
				player.setName(res.getString(3));
				player.setTeam(res.getString("Team"));
				player.setPhone(res.getLong("phone"));
				player.setEmail(res.getString("email"));
				
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}		
		
		
		
		return player;
		
	}
	public int updatePlayer(int id,int j_no,String name,String team,String email,Long phone,String profile_photo) {
		String query="update player set jersyNo=?,Name=?,Team=?,email=?,phone=?,profile_photo=? where id=? ";
		int res=0;
		try {
			Connection con =JDBC_Connection.getConnection();
			PreparedStatement ps =con.prepareStatement(query);
			ps.setInt(1, j_no);
			ps.setString(2,name);
			ps.setString(3, team);
			ps.setString(4, email);
			ps.setLong(5, phone);
			ps.setString(6, profile_photo);
			ps.setInt(7, id);
			
			res=ps.executeUpdate();
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return res;	
	}
	public int updatePlayer(int id,int j_no,String name,String team,String email,Long phone) {
		String query="update player set jersyNo=?,Name=?,Team=?,email=?,phone=?,profile_photo=? where id=? ";
		int res=0;
		try {
			Connection con =JDBC_Connection.getConnection();
			PreparedStatement ps =con.prepareStatement(query);
			ps.setInt(1, j_no);
			ps.setString(2,name);
			ps.setString(3, team);
			ps.setString(4, email);
			ps.setLong(5, phone);
			ps.setInt(6, id);
			
			res=ps.executeUpdate();
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return res;	
	}
	public int deletePlayer(int id) {
		String query="delete from player where id=?";
		int res=0;
		try {
			Connection con =JDBC_Connection.getConnection();
			PreparedStatement ps =con.prepareStatement(query);
			ps.setInt(1, id);
			res=ps.executeUpdate();
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return res;	
	}
		
}
		

