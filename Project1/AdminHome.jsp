<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html> 
<html lang="en"> 
  
<head> 
    <meta charset="UTF-8"> 
    <meta http-equiv="X-UA-Compatible" content="IE=edge"> 
    <meta name="viewport" content="width=device-width,initial-scale=1.0"> 
    <title>Online Voting System</title> 
    <link rel="stylesheet" href="AdminHome1.css"> 
    <link rel="stylesheet" href="responsive.css"> 
    <style>
    img.background {
  width: 100%;
  height: 100%;
  position: absolute;
  left: 0px;
  top: 0px;
  z-index: -1;
 
}
    </style>
</head> 
<body> 
    <!-- for header part -->
    <header> 
        <div class="logosec"> 
            <img src= "https://media.geeksforgeeks.org/wp-content/uploads/20221210182541/Untitled-design-(30).png"
                class="icn menuicn" id="menuicn" alt="menu-icon"> 
                      <div class="logo">Online Voting System(Admin)</div>
            
        </div> 
  
    </header> 
  
    <div class="main-container"> 
        <div class="navcontainer"> 
            <nav class="nav"> 
                <div class="nav-upper-options"> 
                      <div class="nav-option option"> 
                        <img src= "https://media.geeksforgeeks.org/wp-content/uploads/20221210183321/6.png" class="nav-img" alt="institution"> 
                        <a href="AdminHome.jsp"> <h3>Home</h3></a>
                    </div> 
  
                    
  
                    <div class="option2 nav-option">
                        <img src= "https://media.geeksforgeeks.org/wp-content/uploads/20221210183322/9.png" class="nav-img" alt="articles"> 
                        <a href="AddUserForm.jsp"> <h3>Add User</h3></a>
                    </div>
                    <div class="option2 nav-option">
                        <img src= "https://media.geeksforgeeks.org/wp-content/uploads/20221210183322/9.png" class="nav-img" alt="articles"> 
                        <a href="AddSelectionEvent.jsp"> <h3>Add Event</h3></a>
                    </div> 
  
                    <div class="nav-option option3"> 
                        <img src= "https://media.geeksforgeeks.org/wp-content/uploads/20221210183320/5.png" class="nav-img" alt="report"> 
                       <a href="AdminServelt?action=Check"><h3>Check Result</h3></a>
                    </div> 
                    
                    <div class="nav-option option3"> 
                        <img src= "https://media.geeksforgeeks.org/wp-content/uploads/20221210183320/5.png" class="nav-img" alt="report"> 
                       <a href="AdminServelt?action=VU"><h3>View User List</h3></a>
                    </div> 
                    
                    <div class="nav-option option3"> 
                        <img src= "https://media.geeksforgeeks.org/wp-content/uploads/20221210183320/5.png" class="nav-img" alt="report"> 
                       <a href="ViewContender.jsp"><h3>View Contender</h3></a>
                    </div> 
  
                    <div class="nav-option option5"> 
                        <img src= "https://media.geeksforgeeks.org/wp-content/uploads/20221210183323/10.png" class="nav-img" alt="blog"> 
                        <a href="contender.jsp"><h3>Add Contender</h3></a>
                    </div> 
                   
  <div class="nav-option option5"> 
                        <img src= "https://media.geeksforgeeks.org/wp-content/uploads/20221210183323/10.png" class="nav-img" alt="blog"> 
                        <a href="adminlogin.jsp"><h3>Logout</h3></a>
                    </div> 
                    
  
                </div> 
            </nav> 
        </div> 
        <div class="main"> 
    <img class="background" src="image/eventbg.jpg">
            
  	 <div class="row" style="margin:0 5px">
  	 <% 
  	 try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost/project","root","root");
			String totalsql="select Count(userID) from user";
			int total=0;
			Statement stmt=con.createStatement();
			ResultSet rs=stmt.executeQuery(totalsql);
			if(rs.next()) {
			total=rs.getInt(1);
  	 %>
	  	 <div class="box box3"> 
	                    <div class="text"> 
	                        <h2 class="topic-heading">Total Registration</h2> 
	                        <h2 class="topic"><%= total%></h2> 
	                    </div> 
	  <% } %>
	                   
	       </div>   	
       <div class="box box4"> 
      <%
      int totalCast=0;
      String sql="select Count(userID) from firstchoice";
       Statement stmt1=con.createStatement();
			ResultSet rs1=stmt1.executeQuery(sql);
			if(rs1.next()) {
			totalCast=rs1.getInt(1); %>
                    <div class="text"> 
                        <h2 class="topic-heading">Total Casted Votes</h2> 
                        <h2 class="topic"><%= totalCast %></h2> 
                    </div> 
  <% }
  int remainVote=total-totalCast;
   %>
                   
       </div> 
  	 <div class="box box5"> 
                    <div class="text"> 
                        <h2 class="topic-heading">Remaining Votes</h2> 
                        <h2 class="topic"><%= remainVote %></h2> 
                    </div> 
  
                   <% 
                   } catch (Exception e) {
			e.printStackTrace();
		}
                   %>
       </div> 
  	 </div>
      
             <div class="box-container"> 

                <div class="box box1"> 
                    <div class="text"> 
                    <a href="AdminServelt?action=StartVote">
                        <h2 class="topic-heading">Start Voting</h2> </a>
                    </div> 
  
                   
                </div>
                <div class="box box2"> 
                    <div class="text"> 
                    <a href="AdminServelt?action=FinishVote">
                        <h2 class="topic-heading">Finished Voting</h2></a>
                    </div>
                 </div> 
                 <div class="box box2"> 
                    <div class="text"> 
                    <a href="AdminServelt?action=SaveResult">
                        <h2 class="topic-heading">Save Result</h2></a>
                    </div>
                 </div> 
                   
               </div>
        </div> 
    </div> 
  
    <script src="./style.js"></script> 
</body> 
</html>