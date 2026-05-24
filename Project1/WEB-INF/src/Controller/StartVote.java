package Controller;

import java.io.*;
import java.sql.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;
import Model.Contender;
import Util.DBConnection;

public class StartVote extends HttpServlet {
	String firstChoice;
	String secondChoice;
	String MainTitle;
	String[] type=new String[2];
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html;charset=UTF-8");
		req.setCharacterEncoding("UTF-8");
		PrintWriter out=resp.getWriter();
		out.println("<html><body>");
		String action=req.getParameter("action");
		System.out.println(action);
		if(action.equals("Mstartvote")) {
			if(checkStatus())
			StartVote(req,resp);
			else {
				req.setAttribute("Result","ပြိုင်ပွဲ မစတင်သေးပါ။");
				RequestDispatcher rd=req.getRequestDispatcher("MUserVotingPage.jsp");
				rd.forward(req, resp);
			}
		}else if(action.equals("startvote")){
			if(checkStatus())
				StartVote(req,resp);
				else {
					req.setAttribute("Result","The event hasn't started yet!");
					RequestDispatcher rd=req.getRequestDispatcher("UserVotingPage.jsp");
					rd.forward(req, resp);
				}
		}
		else {
			HttpSession session=req.getSession(true);
			session.invalidate();
			RequestDispatcher rd=req.getRequestDispatcher("userlogin.jsp");
			rd.forward(req, resp);
		}
		out.println("</body></html>");
	}
		public boolean checkStatus() {
		boolean flag=false;
		try {
			Connection con=DBConnection.openConnection();
			Statement stmt=con.createStatement();
			String sql="select * from status";
			ResultSet status=stmt.executeQuery(sql);
			if(status.next()) {
				if(status.getInt(1)==1)
					flag=true;
				else
					flag=false;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}
		private void StartVote(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			HttpSession session=req.getSession();
			String userId=(String) session.getAttribute("userID");
			String action=req.getParameter("action");
			/*if(userId==null) {
				RequestDispatcher rd=req.getRequestDispatcher("UserVotingPage.jsp");
				rd.forward(req, resp);
			}
			else {*/
				try {
					Connection con=DBConnection.openConnection();
					Statement stmt=con.createStatement();
				
				String sql="select type from contender group by type";
				ResultSet selectType=stmt.executeQuery(sql);
				int i=0;
				while(selectType.next()) {
					type[i]=selectType.getString(1);
					System.out.println(type[i]);
					i++;
				}
				ArrayList<Contender> ConList1=getFirst(type[0]);
				ArrayList<Contender> ConList2=getFirst(type[1]);
				req.setAttribute("MainTitle",MainTitle);
				req.setAttribute("ConList1", ConList1);
				req.setAttribute("ConList2", ConList2);
				if(action.equals("Mstartvote")) {
				RequestDispatcher rd=req.getRequestDispatcher("MUserVotingPage.jsp");
				rd.forward(req, resp); 
				}
				else {
					RequestDispatcher rd=req.getRequestDispatcher("UserVotingPage.jsp");
					rd.forward(req, resp); 
				}
				
				} catch (SQLException e) {
					e.printStackTrace();
				}
			//}
			}
	
public ArrayList<Contender> getFirst(String type) throws ServletException,IOException {
	ArrayList<Contender> list=new ArrayList<Contender>();
	Contender cont=null;
	try {
		String sql="select * from Contender where type='"+type+"'";
		Connection con=DBConnection.openConnection();
		PreparedStatement ps=con.prepareStatement(sql);
		ResultSet rs=ps.executeQuery();
		while(rs.next()) {
			String[] imageArr=new String[4];
			cont=new Contender();
			MainTitle=rs.getString(1);
			cont.setTitle(rs.getString(1));
			cont.setNumber(rs.getString(2));
			cont.setName(rs.getString(3));
			cont.setType(rs.getString(4));
			imageArr[0]=rs.getString(5);
			imageArr[1]=rs.getString(6);
			imageArr[2]=rs.getString(7);
			imageArr[3]=rs.getString(8);
			cont.setImageFile(imageArr);
			
			list.add(cont);
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	
	return list;
}

protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	resp.setContentType("text/html;charset=UTF-8");
	req.setCharacterEncoding("UTF-8");
	firstChoice=req.getParameter("1stChoice");
	secondChoice=req.getParameter("2ndChoice");	
	HttpSession session=req.getSession();
	String userId=(String)session.getAttribute("userID");
	System.out.println(userId);
		if(checkUser(Integer.parseInt(userId))) {
			req.setAttribute("Result","ဝမ်းနည်းပါတယ်၊ တစ်ကြိမ်သာလျှင် မဲပေးနိုင်ပါသည်");
		}else {
			
			if(firstChoice==null) {
				req.setAttribute("Result","ကျေးဇူးပြု၍ ပထမအဖွဲ့အား ရွေးချယ်ပေးပါ");
			}else if(secondChoice==null) {
				req.setAttribute("Result","ကျေးဇူးပြု၍ ဒုတိယအဖွဲ့အား ရွေးချယ်ပေးပါ");
			}else {
				if(save(Integer.parseInt(userId))) {
					req.setAttribute("Result","မဲ‌ပေးခြင်း အောင်မြင်ပါသည်");
				}else {
					req.setAttribute("Result","မဲ‌ပေးခြင်း မအောင်မြင်ပါ");
				}
				
			}
		}
	try {
		Connection con=DBConnection.openConnection();
		Statement stmt = con.createStatement();
		String sql="select type from contender group by type";
		ResultSet selectType=stmt.executeQuery(sql);
		int i=0;
		while(selectType.next()) {
			type[i]=selectType.getString(1);
			System.out.println(type[i]);
			i++;
		}
		ArrayList<Contender> ConList1=getFirst(type[0]);
		ArrayList<Contender> ConList2=getFirst(type[1]);
		req.setAttribute("ConList1", ConList1);
		req.setAttribute("ConList2", ConList2);
	} catch (SQLException e) {
		e.printStackTrace();
	}
	req.setAttribute("MainTitle",MainTitle);
	RequestDispatcher rd=req.getRequestDispatcher("UserVotingPage.jsp");
	rd.forward(req, resp);
}
private boolean checkUser(int userId2) {
	boolean flag=false;
	try {
		Connection con=DBConnection.openConnection();
		String sql="select * from firstchoice where userId='"+userId2+"'";
		PreparedStatement ps=con.prepareStatement(sql);
		ResultSet rs=ps.executeQuery();
		
		while(rs.next()) {
			System.out.println("hello");
			if(userId2==rs.getInt(3)) {
				System.out.println("have");
				flag=true;
				break;
			}
		}
	} catch (SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	return flag;
}
private boolean save(int userId) {
	
	boolean flag=false;
	try {
		Connection con=DBConnection.openConnection();
		String sql1="insert into  firstchoice(choice,userid) values(?,?)";
		String sql2="insert into  secondchoice(choice,userid) values(?,?)";
		PreparedStatement ps1=con.prepareStatement(sql1);
		PreparedStatement ps2=con.prepareStatement(sql2);
		ps1.setString(1,firstChoice);
		ps2.setString (1,secondChoice);
		ps1.setInt(2,userId);
		ps2.setInt(2,userId);
		int row1=ps1.executeUpdate();
		int row2=ps2.executeUpdate();
		if(row1>0&&row2>0) {
			System.out.print("Success");
			flag=true;
		}
	} catch (SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	return flag;
}
}
