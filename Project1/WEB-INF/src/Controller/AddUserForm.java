package Controller;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

import Util.DBConnection;

public class AddUserForm extends HttpServlet {
	String name;
	String password;
	public void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		response.setContentType("text/html;charset=UTF-8");
		request.setCharacterEncoding("UTF-8");
		name= request.getParameter("name");
		password = request.getParameter("pass");
		String userId=request.getParameter("userId");
		AdminServlet admin=new AdminServlet();
		if(!userId.isEmpty()) {
			if(update(Integer.parseInt(userId))) {
				request.setAttribute("MSG", "ပြင်ဆင်မှု အောင်မြင်သည်");
				admin.ViewUser(request,response);}
			else {
				request.setAttribute("MSG", "ပြင်ဆင်မှု မအောင်မြင်ပါ");
				admin.ViewUser(request,response);}
			RequestDispatcher rd=request.getRequestDispatcher("/ViewUser.jsp");
			rd.forward(request, response);
		}
		else if(name.equals(" ")||password.equals(" ")||name.equals("null")||password.equals("null")) {
			request.setAttribute("MSG", "Invalid Information");
			RequestDispatcher rd=request.getRequestDispatcher("/AddUserForm.jsp");
			rd.forward(request, response);
		}
		else {
			
		System.out.println("In Servlet, User info is "+ "" + name + "" + password);
		try {
			
			Connection conn = DBConnection.openConnection();
			String sql="insert into user(name,password) values(?,?)";
			PreparedStatement ps=conn.prepareStatement(sql);
			ps.setString(1, name);
			ps.setString(2,password);
			int row=ps.executeUpdate();
			if(row>0){
				request.setAttribute("MSG", "Successfully Add");
				RequestDispatcher rd=request.getRequestDispatcher("/AddUserForm.jsp");
				rd.forward(request, response);
			}
		}
		 catch (SQLException e) {
			System.out.println("Error connecting to database>>>>>" + e);
		}
		
		
		}
	}

	private boolean update(int userid) {
		boolean flag=false;
		try {
			Connection con=DBConnection.openConnection();
			String sql="update user set name=?,password=? where userid="+userid;
			PreparedStatement ps=con.prepareStatement(sql);
			ps.setString(1,name);
			ps.setString(2,password);
			int row=ps.executeUpdate();
			if(row>0)
				flag=true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}

	
	
}