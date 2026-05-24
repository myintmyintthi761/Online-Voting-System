<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<html>
    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width,initial-scale=1-0">
        <title>Survey Form</title>
        <link rel="stylesheet" href="Unuserhome.css">
        <link rel="stylesheet" href="Dropbar.css">
    </head>
    <body>

            <header>
                <nav class="navigation">
                <div class="menubar">
                    <div><a href="UserHome1.jsp">Home</a></div>
                    <div> <a href="StartVote?action=startvote">Start Vote</a></div>
                    <div><a href="about.jsp">About</a></div>
                    <div><a href="contact.jsp">Contact</a></div>
                    <div><a href="setting.jsp">Setting</a></div>
                    
                    <div style="margin-left:25px">
	                    <ul class="menu">
				            <li>View Result
					            <ul>
					            <% 
					            try {
									Class.forName("com.mysql.cj.jdbc.Driver");
									Connection con=DriverManager.getConnection("jdbc:mysql://localhost/project","root","root");
									String sql="select mtitle from result group by mtitle";
									Statement stmt=con.createStatement();
									ResultSet rs1=stmt.executeQuery(sql);
									while(rs1.next()) {
					            %>
					                <li><a href="ViewResult?mainTitle=<%= rs1.getString(1) %>&type=UserHome1"><%= rs1.getString(1) %></a></li>       
					                <% } %>
					             </ul>
				        	</li>
				       </ul>
	        </div>
	         <div><a href="StartVote?action=logout">Logout</a></div>
        </div>
                </nav>
          
            </header>
        <div class="maincontainer">
        <% 
			String totalsql="select Number,Name,Type,image1 from contender";
			ResultSet rs=stmt.executeQuery(totalsql);
			while(rs.next()) {
			
  	 %>
	        <div class="row"> 
	        	<img src="image/<%= rs.getString(4) %>">
	        	<h4><%= rs.getString(2) %></h4>
	        	<h4><%= rs.getString(1) %></h4>
	        	<h4><%= rs.getString(3) %></h4>
	         </div>
	<% }
	}catch (Exception e) {
			e.printStackTrace();
		}
                   %>
        </div>
            
        </body>
        </html>