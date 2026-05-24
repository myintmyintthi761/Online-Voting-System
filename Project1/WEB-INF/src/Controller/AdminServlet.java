package Controller;
import java.io.IOException;
import java.time.LocalDate;
import Model.*;
import java.sql.*;
import java.util.ArrayList;
import java.io.*;
import Util.DBConnection;
import javax.servlet.*;
import javax.servlet.http.*;
public class AdminServlet extends HttpServlet {
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		resp.setContentType("text/html;charset=UTF-8");
		req.setCharacterEncoding("UTF-8");
		String action=req.getParameter("action");//for href action="Check"
		if(action.equals("Check")) {
			ArrayList<CheckResult> flist=CheckFirstGroup();//check winner from the firstchoice table
			ArrayList<CheckResult> slist=CheckSecondGroup();//check winner from the secondchoice table
			req.setAttribute("flist",flist);//sent flist to CheckResult.jsp
			req.setAttribute("slist",slist);//sent slist to CheckResult.jsp
			RequestDispatcher rd=req.getRequestDispatcher("/CheckResult.jsp");
			rd.forward(req, resp);
		}
		else if(action.equals("VU")) {
			ViewUser(req,resp);
		}
		else if(action.equals("StartVote")) {
			StartVote();
			resp.sendRedirect("AdminHome.jsp");
		}
		else if(action.equals("FinishVote")) {
			FinishVote();
			resp.sendRedirect("AdminHome.jsp");
		}
		else if(action.equals("SaveResult")) {
			StartVote startvote=new StartVote();
			if(!startvote.checkStatus()) {
				SaveResult();
			}
			resp.sendRedirect("AdminHome.jsp");
		}
		else if(action.equals("Uupdate")) {
			getUser(req,resp);
		}
		else if(action.equals("Udelete")) {
			deleteUser(req,resp);
		}
		else if(action.equals("Cupdate")) {
			getContender(req,resp);
		}
		else if(action.equals("Cdelete")) {
			deleteContender(req,resp);
		}
	}

private void deleteContender(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String number=req.getParameter("Number");
		try {
			Connection conn=DBConnection.openConnection();
			String sql="delete from contender where number='"+number+"'";
			Statement stmt=conn.createStatement();
			int row=stmt.executeUpdate(sql);
			if(row>0) {
				RequestDispatcher rd=req.getRequestDispatcher("/ViewContender.jsp");
				rd.forward(req, resp);
			}
		}
		catch (SQLException e) {
			e.printStackTrace();
		}
	}

private void SaveResult() {
	Totalvote totalVote=null;int i = 0;int j=0;int noOfPrice=0;
	Totalvote totalVote1=null;
	ArrayList<Totalvote> list1=new ArrayList<Totalvote>();
	ArrayList<Totalvote> list2=new ArrayList<Totalvote>();
	try {
		Connection conn=DBConnection.openConnection();
		String fsql="select choice,Count(userid) from firstchoice group by choice order by count(userid) DESC";
		String ssql="select choice,Count(userid) from secondchoice group by choice order by count(userid) DESC";
		Statement stm=conn.createStatement();
		ResultSet rs=stm.executeQuery(fsql);
		while(rs.next()) {
			totalVote=new Totalvote();
			totalVote.setNumber(rs.getString(1));
			totalVote.setVotes(rs.getInt(2));
			list1.add(totalVote);
			System.out.println("Number="+rs.getString(1)+",Count="+rs.getInt(2));
		}
		ResultSet rs1=stm.executeQuery(ssql);
		while(rs1.next()) {
			totalVote1=new Totalvote();
			totalVote1.setNumber(rs1.getString(1));
			totalVote1.setVotes(rs1.getInt(2));
			list2.add(totalVote1);
			System.out.println("Number="+rs1.getString(1)+",Count="+rs1.getInt(2));
		}
		
		String noOfPriceSql="select noofprice from event";
		ResultSet price=stm.executeQuery(noOfPriceSql);
		if(price.next()) {
			noOfPrice=price.getInt(1);
		}
		String[] pricearr= {"First Winner","Second Winner","Third Winner","Fourth Winner"};
		for(Totalvote result1:list1) {
			if(i<noOfPrice)
				store(result1,pricearr[i]);
			else 
				break;
			i++;
		}
		System.out.println(i);
		System.out.println(j);
		for(Totalvote result1:list2 ) {
			if(j<noOfPrice)
				store(result1,pricearr[j]);
			else 
				break;
			j++;
		}
		System.out.println(j);
	}
	catch (SQLException e) {
		e.printStackTrace();
	}
	}

private void store(Totalvote result1,String prize) {
	String Number=result1.getNumber();
	 long millis=System.currentTimeMillis();  
     Date date=new Date(millis);
	 
	try {
		Connection conn=DBConnection.openConnection();
		String sql="select * from contender where Number='"+Number+"'";
		Statement stmt=conn.createStatement();
		ResultSet rs=stmt.executeQuery(sql);
		Contender cnd=null;
		while(rs.next()) {
			cnd=new Contender();
			cnd.setTitle(rs.getString(1));
			cnd.setNumber(rs.getString(2));
			cnd.setName(rs.getString(3));
			cnd.setType(rs.getString(4));
			cnd.setPhoto(rs.getString(5));
		}
		String insertResult="insert into result (Number,Name,MTitle,Type,position,Date,image) values(?,?,?,?,?,?,?)";
		PreparedStatement ps=conn.prepareStatement(insertResult);
		ps.setString(1, cnd.getNumber());
		ps.setString(2, cnd.getName());
		ps.setString(3, cnd.getTitle());
		ps.setString(4, cnd.getType());
		ps.setString(5, prize);
		ps.setDate(6, date);
		ps.setString(7, cnd.getPhoto());
	int row=ps.executeUpdate();
		
		
	}
	catch (SQLException e) {
		e.printStackTrace();
	}
}

private void FinishVote() {
	try {
		Connection conn=DBConnection.openConnection();
		String sql="update status set status="+0;
		Statement stmt=conn.createStatement();
		int row=stmt.executeUpdate(sql);
		
	}
	catch (SQLException e) {
		e.printStackTrace();
	}
	
	}

private void StartVote() {
	try {
		Connection conn=DBConnection.openConnection();
		String sql="update status set status="+1;
		Statement stmt=conn.createStatement();
		int row=stmt.executeUpdate(sql);
		
	}
	catch (SQLException e) {
		e.printStackTrace();
	}
}
	

public void ViewUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	ArrayList<User> userlist=getUserList();
	req.setAttribute("userlist",userlist);
	RequestDispatcher rd=req.getRequestDispatcher("/ViewUser.jsp");
	rd.forward(req, resp);{
		
	}
}
	private void deleteUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String userId=req.getParameter("userId");
		try {
			Connection conn=DBConnection.openConnection();
			String sql="delete from user where userId="+userId;
			Statement stmt=conn.createStatement();
			int row=stmt.executeUpdate(sql);
			ViewUser(req,resp);
		}
		catch (SQLException e) {
			e.printStackTrace();
		}
	}

	private void getUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String userId=req.getParameter("userId");
		User user=get(Integer.parseInt(userId));
		req.setAttribute("user",user);
		RequestDispatcher rd=req.getRequestDispatcher("/AddUserForm.jsp");
		rd.forward(req, resp);
	}
	private User get(int userId) {////get update user info
		User user=new User();
		try {
			Connection conn=DBConnection.openConnection();
			String sql="select * from user where userId="+userId;
			Statement stmt=conn.createStatement();
			ResultSet rs=stmt.executeQuery(sql);
			
			if(rs.next()) {
				user=new User();
				user.setUserId(rs.getInt(3));
				user.setName(rs.getString(1));
				user.setPassword(rs.getString(2));
			}
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		return user;
	}
	
	
	private void getContender(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String Number=req.getParameter("Number");
		Contender cont=get(Number);
		req.setAttribute("Contender",cont);
		RequestDispatcher rd=req.getRequestDispatcher("/contender.jsp");
		rd.forward(req, resp);
	}
	private Contender get(String number) {
		Contender cont=null;
		try {
			Connection conn=DBConnection.openConnection();
			String sql="select * from contender where Number='"+number+"'";
			Statement stmt=conn.createStatement();
			ResultSet rs=stmt.executeQuery(sql);
			
			if(rs.next()) {
				
				String[] imageArr=new String[4];
				cont=new Contender();
				cont.setTitle(rs.getString(1));
				cont.setNumber(rs.getString(2));
				cont.setName(rs.getString(3));
				cont.setType(rs.getString(4));
				imageArr[0]=rs.getString(5);
				imageArr[1]=rs.getString(6);
				imageArr[2]=rs.getString(7);
				imageArr[3]=rs.getString(8);
				cont.setImageFile(imageArr);
			}
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		return cont;
	}

	private ArrayList<User> getUserList() {
		ArrayList<User> list=new ArrayList<User>();
		try {
			Connection conn=DBConnection.openConnection();
			String sql="select * from user";
			Statement stmt=conn.createStatement();
			ResultSet rs=stmt.executeQuery(sql);
			User user=null;
			while(rs.next()) {
				user=new User();
				user.setUserId(rs.getInt(3));
				user.setName(rs.getString(1));
				user.setPassword(rs.getString(2));
				list.add(user);
			}
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		return list;
	}

	private ArrayList<CheckResult> CheckSecondGroup() {
		ArrayList<CheckResult> list=new ArrayList<CheckResult>();
		
		try {
			Connection con=DBConnection.openConnection();
			Statement stmt = con.createStatement();
			String sql="select choice,count(userid) from secondchoice group by(choice);";
			ResultSet rs=stmt.executeQuery(sql);
			CheckResult check=null;
			while(rs.next()){
				check=new CheckResult();
				check.setNumber(rs.getString(1));
				check.setCountVote(rs.getInt(2));
				list.add(check);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}
	private ArrayList<CheckResult> CheckFirstGroup() {
		ArrayList<CheckResult> list=new ArrayList<CheckResult>();
			try {
				Connection con=DBConnection.openConnection();
				Statement stmt = con.createStatement();
				String sql="select choice,count(userid) from firstchoice group by(choice)";
				ResultSet rs=stmt.executeQuery(sql);
				CheckResult check=null;
				while(rs.next()){
					check=new CheckResult();
					check.setNumber(rs.getString(1));
					check.setCountVote(rs.getInt(2));
					list.add(check);
				}
			} catch (SQLException e) {
				e.printStackTrace();
			}
	return list;
	}

	protected void doPost(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException{
		resp.setContentType("text/html;charset=UTF-8");
		req.setCharacterEncoding("UTF-8");
		PrintWriter out=resp.getWriter();
		try {
			Connection con=DBConnection.openConnection();
			Admin a=new Admin();
			Statement stmt=con.createStatement();
			String name1=req.getParameter("name");
			String pass1=req.getParameter("pswd");
			ResultSet rs=stmt.executeQuery("select * from admin where Name='"+name1+"'");
			System.out.println("Start");
			while(rs.next()) {
				 a.setName(rs.getString(1));
				 a.setEmail(rs.getString(2));
				 a.setPassword(rs.getString(3));
				 System.out.println("name"+a.getName()+"email"+a.getEmail()+"pass"+a.getPassword());
				 
			}
			stmt.close();
			con.close();
		
		System.out.println("Ready");
		if(name1.equals(a.getName())&&pass1.equals(a.getPassword()) ){
			RequestDispatcher rd=req.getRequestDispatcher("/AdminHome.jsp");
			//out.println("<font color='red'><h2> Invalid Password</h2></font>");
			rd.forward(req, resp);
					}
		else {
			req.setAttribute("MSG","Invalid Admin");
			RequestDispatcher rd=req.getRequestDispatcher("/adminlogin.jsp");
			//out.println("<font color='red'><h2> Invalid Password</h2></font>");
			rd.forward(req, resp);
		}
		
			
			
	
		}catch(Exception e) {
			System.out.println(e);
		}
		}
	
}
