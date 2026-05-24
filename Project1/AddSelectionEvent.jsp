<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<html>
<head>
<meta charset="ISO-8859-1">
<link rel="stylesheet" href="AdminHome1.css"> 
 <link rel="stylesheet" href="responsive.css"> 
<link rel="stylesheet" href="Contender.css">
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
        <img class="background" src="image/bg7.jpg">
    <center id="contenderMain">
    <h1>Add Event Form</h1>
    
    <form action="AddEvent" method="get" enctype="multipart/form-data">
    <table border="0">
    <tr><td id="Info"><label>ပြိုင်ပွဲအမည်:</label></td>
    <td><input type="text" name="MainTitle" class="info"></td>
    </tr>
    <tr><td id="Info"><label>ဆုအရေအတွက်:</label></td>
    <td><input type="text" name="Number" class="info"></td>
    </tr>
    <tr>
    <td id="Info"></td>
        <td><input type="submit" name="btn" value="AddEvent" class="info">
    </tr>
    </table>
    </form>
    </center>
    </div>
    <script src="./style.js"></script>
    </body>
    </html>