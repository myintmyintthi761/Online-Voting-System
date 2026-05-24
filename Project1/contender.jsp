<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<html>
<head>
<meta charset="ISO-8859-1">
<link rel="stylesheet" href="AdminHome1.css"> 
 <link rel="stylesheet" href="responsive.css"> 
<link rel="stylesheet" href="Contender.css">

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
    <img class="background" ">
    <center id="contenderMain">
    <h1>Add Contender Form</h1>
    <p><font color="red">${MSG}</font></p>
     
    <form action="ContenderAdd" method="post" enctype="multipart/form-data">
    
    <table border="0">
    <tr><td id="Info"><label>ပြိုင်ပွဲအမည်:</label></td>
    <td><select name="MainTitle" value="${Contender.title}">
    <% 
  	 try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost/project","root","root");
			String sql="select Maintitle from event";
			Statement stmt=con.createStatement();
			ResultSet rs=stmt.executeQuery(sql);
			while(rs.next()) {
			
  	 %>
    <option><%=rs.getString(1) %></option>
    <% } }
    catch (Exception e) {
			e.printStackTrace();
		}
                   %>
    </select></td>
    </tr>
    <tr><td id="Info"><label>ပြိုင်ပွဲ၀င်နံပါတ်:</label></td>
    
    <td><input type="text" name="Number" class="info" value="${Contender.number}"></td>
    </tr>
    <tr><td id="Info"><label>ပြိုင်ပွဲ၀င်နာမည်:</label></td>
    <td><input type="text" name="Name" class="info" value="${Contender.name}"></td>
    </tr>
    <tr><td id="Info"><label>ပြိုင်ပွဲ၀င်အမျိုးအစား:</label></td>
    <td><input type="text" name="Type" class="info" value="${Contender.type}"></td>
    </tr>
    <tr><td id="Info"><label>ပြိုင်ပွဲ၀င်ပုံ ၁:</label></td>
    <td><input type="file" name="image1" values="${Contender.imageFile[1]}"></td>
    </tr>
    <tr><td id="Info"><label>ပြိုင်ပွဲ၀င်ပုံ ၂: </label></td>
    <td><input type="file" name="image2" values="${Contender.imageFile[2]}"></td>
    </tr>
    <tr><td id="Info"><label>ပြိုင်ပွဲ၀င်ပုံ ၃:</label></td>
    <td><input type="file" name="image3" values="${Contender.imageFile[3]}"></td>
    </tr>
   <tr><td id="Info"><label>ပြိုင်ပွဲ၀င်ပုံ ၄:</label></td>
    <td><input type="file" name="image4" values="${Contender.imageFile[4]}"></td>
    </tr>
    <tr>
    <td id="Info"></td>
        <td><input type="submit" name="btn" value="AddContender" class="info">
    </tr>
    </table>
   
    </form>
    </center>
    </div>
    <script src="./style.js"></script>
    </body>
    </html>