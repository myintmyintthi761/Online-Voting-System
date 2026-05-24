<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
  
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Page</title>
    <link rel="stylesheet" href="UserVotingPage2.css">
        <link rel="stylesheet" href="DropBar1.css">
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
					                <li><a href="ViewResult?mainTitle=<%= rs1.getString(1) %>"><%= rs1.getString(1) %></a></li>       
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
<form action="Vote" method="post">
<input type="hidden" name="userId" value="${userId}">
    <h1>${MainTitle}</h1>
        <h1>Please select the only contender of your choice</h1>
        <p>${Result}</p>
    <div id="container">
        <c:forEach items="${ConList1}" var="first">
        <div id="row">
           <div id="infoSide">
                <table border="1" >
                    <tr>
                        <td></td>
                        <td > <h3>Number:</h3></td>
                        <td><h3>${first.number}</h3></td>
                    </tr>
                    <tr>
                        <td><input type="radio" name="1stChoice" value="${first.number}" id="radio"></td>
                        <td ><h3>Name:</h3></td>
                        <td><h3>${first.name}</h3></td>
                    </tr>
                    <tr>
                        <td></td>
                        <td ><h3>Type:</h3></td>
                        <td><h3>${first.type}</h3></td>
                    </tr>
                    
                </table>
            </div>
            
            <div id="imgSide">
                <div id="firstRow">
                    <img src="image/${first.imageFile[0]}">
                    <img src="image/${first.imageFile[1]}">
                </div>
                <div id="secondRow">
                    <img src="image/${first.imageFile[2]}">
                    <img src="image/${first.imageFile[3]}">
                </div>
            </div>
        </div>
        </c:forEach>
         <c:forEach items="${ConList2}" var="second">
        <div id="row">
         <div id="infoSide">
                <table border="1">
                    <tr>
                        <td></td>
                        <td><h3>Number:</h3></td>
                        <td><h3>${second.number}</h3></td>
                    </tr>
                    <tr>
                        <td><input type="radio" name="2ndChoice" value="${second.number}"></td>
                        <td><h3>Name:</h3></td>
                        <td><h3>${second.name}</h3></td>
                    </tr>
                    <tr>
                        <td></td>
                        <td><h3>Type:</h3></td>
                        <td><h3>${second.type}</h3></td>
                    </tr>
                </table>
               
            </div>
            <div id="imgSide">
                <div id="firstRow">
                    <img src="image/${second.imageFile[0]}">
                    <img src="image/${second.imageFile[1]}">
                </div>
                <div id="secondRow">
                    <img src="image/${second.imageFile[2]}">
                    <img src="image/${second.imageFile[3]}">
                </div>
            </div>
        </div>
        </c:forEach>
    </div>
   
        <input type="submit" name="confirm" value="Confirm" id="confirmbtn">
    </form>
</body>
</html>