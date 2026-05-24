package Controller;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.*;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import Model.*;
import Util.DBConnection;
public class ViewResult extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html;charset=UTF-8");
		req.setCharacterEncoding("UTF-8");
		String MainTitle=req.getParameter("mainTitle");
		String type=req.getParameter("type");
		HttpSession session=req.getSession();
		String userId=(String) session.getAttribute("userID");
		System.out.println("hello");
		System.out.println(MainTitle);
		ArrayList<MViewResult> upgradeList=new ArrayList<MViewResult>();
		try {
			Connection con=DBConnection.openConnection();
			String sql="select * from result where mtitle='"+MainTitle+"' order by date desc";
			Statement stmt=con.createStatement();
			ResultSet rs=stmt.executeQuery(sql);
			System.out.println("Start");
			MViewResult view=null;
			while(rs.next()) {
					view=new MViewResult();
					view.setNumber(rs.getString(1));
					view.setName(rs.getString(2));
					view.setMainTitle(rs.getString(3));
					view.setType(rs.getString(4));
					view.setPosition(rs.getString(5));
					view.setDate(rs.getDate(6));
					view.setImage(rs.getString(7));
					System.out.println(rs.getString(2));
					upgradeList.add(view);
				}
				}catch(Exception e) {
					System.out.println(e);
				}
		req.setAttribute("MainTitle", MainTitle);
		req.setAttribute("upgradeList", upgradeList);
		if(type.equals("UserHome1")) {
			RequestDispatcher rd=req.getRequestDispatcher("UViewResult.jsp");
			rd.forward(req, resp);
		}else if(type.equals("MUserHome1")) {
			RequestDispatcher rd=req.getRequestDispatcher("Mviewresult.jsp");
			rd.forward(req, resp);
		}else if(type.equals("Unuserhome")) {
			RequestDispatcher rd=req.getRequestDispatcher("viewresult.jsp");
			rd.forward(req, resp);
		}
		else {
			RequestDispatcher rd=req.getRequestDispatcher("MUnviewresult.jsp");
			rd.forward(req, resp);
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html;charset=UTF-8");
		req.setCharacterEncoding("UTF-8");
		HttpSession session=req.getSession();
		String userId=(String) session.getAttribute("userID");
		System.out.println("hello");
		
		String MainTitle=req.getParameter("Mtitile");
		String search=req.getParameter("search");
		System.out.println(search);
		ArrayList<MViewResult> upgradeList=new ArrayList<MViewResult>();
		try {
			Connection con=DBConnection.openConnection();
			String sql="select * from result where '"+search+"' in (Number,Name,Mtitle,Type,position,Date)";
			System.out.println(sql);
			Statement stmt=con.createStatement();
			ResultSet rs=stmt.executeQuery(sql);
			
			System.out.println("Start");
			MViewResult view=null;
			while(rs.next()) {
					view=new MViewResult();
					view.setNumber(rs.getString(1));
					view.setName(rs.getString(2));
					view.setMainTitle(rs.getString(3));
					view.setType(rs.getString(4));
					view.setPosition(rs.getString(5));
					view.setDate(rs.getDate(6));
					view.setImage(rs.getString(7));
					System.out.println(rs.getString(2));
					upgradeList.add(view);
				}
				}catch(Exception e) {
					System.out.println(e);
				}
		req.setAttribute("MainTitle", MainTitle);
		req.setAttribute("upgradeList", upgradeList);
		
		if(userId==null) {
			RequestDispatcher rd=req.getRequestDispatcher("viewresult.jsp");
			rd.forward(req, resp);
		}
		else {
			RequestDispatcher rd=req.getRequestDispatcher("UViewResult.jsp");
			rd.forward(req, resp);
		}
		
		
	}
	
	
}
