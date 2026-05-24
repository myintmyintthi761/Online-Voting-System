package Controller;
import java.sql.*;
import java.util.ArrayList;
import java.io.*;

import javax.servlet.*;
import javax.servlet.http.*;

import Model.Contender;
import Model.User;
import Util.DBConnection;
public class UserLoginform extends HttpServlet{
	
	protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
		resp.setContentType("text/html;charset=UTF-8");
		req.setCharacterEncoding("UTF-8");
		PrintWriter out=resp.getWriter();
		String btn=req.getParameter("btn");
		String name=req.getParameter("name");
		System.out.print(name);
		String pass=req.getParameter("password");
		try {
			Connection con=DBConnection.openConnection();
			User s=new User();
			Statement stmt=con.createStatement();
			ResultSet rs=stmt.executeQuery("select * from user where Name='"+name+"'");
			System.out.println("Start");
			while(rs.next()) {
				 s.setName(rs.getString(1));
				 s.setPassword(rs.getString(2));
				 s.setUserId(rs.getInt(3));
				 System.out.println("name"+s.getName()+"pass"+s.getPassword()+"userId"+s.getUserId());
			}
			
		if(name.equals(s.getName())&&pass.equals(s.getPassword()) ){
			HttpSession session=req.getSession();
			session.setAttribute("userID", String.valueOf(s.getUserId()));
			RequestDispatcher rd=req.getRequestDispatcher("MUserHome1.jsp");
			rd.forward(req, resp);
		}
		else {
			req.setAttribute("MSG","Invalid User");
			RequestDispatcher rd=req.getRequestDispatcher("/userlogin.jsp");
			rd.forward(req, resp);
		}
		stmt.close();
		con.close();
		}catch(Exception e) {
			System.out.println(e);
		}
		
}
	
}
