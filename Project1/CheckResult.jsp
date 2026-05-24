<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
<meta charset="UTF-8"> 
    <meta http-equiv="X-UA-Compatible" content="IE=edge"> 
    <meta name="viewport" content="width=device-width,initial-scale=1.0"> 
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
 <link rel="stylesheet" href="AdminHome1.css"> 
 <link rel="stylesheet" href="responsive.css"> 
  <link rel="stylesheet" href="CheckResult1.css"> 
  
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
 <center>
<h1>မဲစာရင်း</h1>
<table align="center" border="3">
<thead>
<tr>
<th><h2>ပြိုင်ပွဲ၀င်နံပါတ်</h2></th>
<th><h2>မဲပေးသူအရေအတွက်</h2></th>
</tr>
</thead>
<tbody>
<c:forEach items="${flist}" var="first">
<tr>
<td>${first.number}</td>
<td>${first.countVote}</td>
</tr>
</c:forEach>
</tbody>
</table>
<table align="center" border="3">
<thead>
<tr>
<th><h2>ပြိုင်ပွဲ၀င်နံပါတ်</h2></th>
<th><h2>မဲပေးသူအရေအတွက်</h2></th>
</tr>
</thead>
<tbody>
<c:forEach items="${slist}" var="sirst">
<tr>
<td>${sirst.number}</td>
<td>${sirst.countVote}</td>
</tr>
</c:forEach>
</tbody>
</table>
</center>
</div>
<script src="./style.js"></script>
</body>
</html>