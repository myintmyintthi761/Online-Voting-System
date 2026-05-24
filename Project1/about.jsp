<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
   
    <title>Online Voting</title>
    <link rel="stylesheet" href="Unuserhome.css">
        <link rel="stylesheet" href="Dropbar.css">   
    <style>
        img.background {
  width: 100%;
     min-height: 100vh;
  position: absolute;
  left: 0px;
  top: 0px;
  z-index: -1;
 
}
        p{
            font-size: 2rem;
        letter-spacing:0.5px;
     margin-left: 2%;
    color: rgb(207, 191, 39);
    margin-top: 10%;
        }
        table{
            font-size:1.5rem ;
            color: rgb(207, 191, 39);
            margin-left: 4%;
            margin-top:5%;
        }
        .ph{
        margin-right:700px;
        }
        .pp{
        margin-bottom:20px;
        }
        .pp p{
    text-decoration: none;
   padding: 5px 20px;
   border: 1px solid #64d8d2;
   border-radius: 10px ;
   box-shadow: 5px 5px 5px #7bdfb8;
   font-size: 2rem;
   font-weight: bold;
    }
    </style>

    </head>
    <body>
    <img class="background" src="image/p4.jpg">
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
				       <% }catch (Exception e) {
			e.printStackTrace();
		}
                   %>
	        </div>
	         <div><a href="StartVote?action=logout">Logout</a></div>
        </div>
                </nav>
          
            </header>
    
   <div class="ph">
       <div class="pp" ><p>We are study of Computer Studies Monywa.Our<br> major is Computer Science and we are Second <br>Year students(Semester(II)).
            We created this <br>project for voting of our university in 2024.
            This <br>project will be usefuled for university and other<br> organizations. 
           Our goal is aimed  to make voting<br> process more accessible,convenient,and efficient.
       </p> </div>
    <table align="left" class="tb">
        <tr><td>Mg Thein Than Oo</td><td>theinthanoo229376@gmail.com</td></tr>
        <tr><td>Mg Zar Ni Htun</td><td>zarnitun582180123@gmail.com</td></tr>
        <tr><td>Mg Zin Ko Myat</td><td>zinkomyat42@gmail.com</td></tr>
        <tr><td>Mg Aung Khant Min</td><td>akxantmin@gmail.com</td></tr>
        <tr><td>Ma Myint Myint Thi</td><td>myintmyintthi761@gmail.com</td></tr>
        <tr><td>Ma Shwe Wutt Yi Khaing</td><td>shwek5374@gmail.com</td></tr>
        <tr><td>Ma Shwe Zin Ei</td><td>shwezinei198112@gmail.com</td></tr>
    </table>
</div>
    
    </body>
       </html>