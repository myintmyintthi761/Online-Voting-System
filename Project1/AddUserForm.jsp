<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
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
p {
	color: seagreen;
	font-style: italic;
	font-family: Arial, Verdana, Sans-serif;
	font-size: 2em;
	margin-bottom:20px;
}
table {
	width:40%;
	height:auto;
	
}
td{
	text-align:left;
padding-top:60px;
padding-bottom:60px;
width:40px;
height:70px;
}
#name,h1{
border-radius:5px;
width:auto;
height:40px;
color:red;
font-size:30px;
}
#info{
height:40px;
font-size:20px;
border-color:red;
border-style: double;
color:darkblue;
border-radius:5px;
}
button{
width:150px;
height:40px;
color: red;
border-radius:10px;
border-style:double;
border-color:red;
}
button:hover{
color: white;
border-color:black;
background-color:red;
}
  </style>
</head>
<body>
<header>

<div class="logosec"> 
            <img src= "https://media.geeksforgeeks.org/wp-content/uploads/20221210182541/Untitled-design-(30).png" class="icn menuicn" id="menuicn" alt="menu-icon"> 
             <div class="logo" >Online Voting System (Admin) </div> 
            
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
  
                </div> 
            </nav> 
        </div> 
        
        <div class="main"> 
         <img class="background" src="image/bg3.jpg">
        <center>

	<p>${MSG}</p>
	<center><h1>ADD USER FORM</h1></center>
	<form action="AddUser" method="post">
		
			<table  border="0">
				
				<tr>
					<td id="name"><h1>Name:</h1></td>
					<td><input type="text" name="name" required="required" id="info" value="${user.name}">
					</td>
				</tr>
				
				<tr>
					<td id="name"><h1>Password:</h1></td>
					<td><input type="password" name="pass" required="required" id="info" value="${user.password}">
					<input type="hidden" name="userId" value="${user.userId}">
					</td>
				</tr>
				<tr>
				<td></td>
				<td><button value="submit" name="btn"><h3>Submit</h3></button></td>
				
				</tr>
			</table>
	
				
				
				
	</form>
	</div>
	<script src="./style.js"></script>
</body>
</html>