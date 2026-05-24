<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <title>Setting</title>
    <link rel="stylesheet" href="Unuserhome.css">
    <link rel="stylesheet" href="Dropbar.css">
    <link rel="stylesheet" href="setting.css">
    <style>
        img.background {
      width: 100%;
      height: 100%;
      position: absolute;
      left: 0px;
      top: 0px;
      z-index: -1;
      
     
    }
    body{
       margin: 0;
       padding: 0;
       overflow: hidden;
       display: flex;
       justify-content: center;
       align-items: center;
       height: 100vh;
       position: relative;

    }
    img{
        position: absolute;
        top:0;
        left: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
       filter: brightness(55%);
    }
        </style>
</head>
<body>
    <header>
                <nav class="navigation">
                <div class="menubar">
                    <div><a href="Unuserhome.jsp">Home</a></div>
                    <div><a href="Uabout.jsp">About</a></div>
                    <div><a href="Ucontact.jsp">Contact</a></div>
                    <div><a href="Usetting.jsp">Setting</a></div>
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
					                <li><a href="ViewResult?mainTitle=<%= rs1.getString(1) %>&type=Unuserhome"><%= rs1.getString(1) %></a></li>       
					                <% } %>
					             </ul>
				        	</li>
				       </ul><% }catch (Exception e) {
			e.printStackTrace();
		}
                   %>
	        </div>
        </div>
                </nav>
            </header>
    <div class="container"><center>
        <h1>Here, select the language that is convencient for you.</h1>
        <div class="changeLan"><button class="btn"><a href="Unuserhome.jsp"> <h3>English</h3></a></button>
            <i class="fa fa-arrow-left" style="font-size:32px;color:red;"></i>
             <i class="fa fa-arrow-right" style="font-size:32px;;color:red;"></i>
             <button class="btn"><a href="MUnuserhome.jsp"> <h3>မြန်မာ</h3></a></button>
        </div>
        <br>
        </center><img class="background" src="image/settingbg.jpg" >
        </div>
        
</body>
</html>