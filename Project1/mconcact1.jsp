<%@ page language="java" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    
    <title>Cake Shop</title>
    
    <link rel="stylesheet" href="Unuserhome.css">
        <link rel="stylesheet" href="Dropbar.css">
        
    <style>
        
    </style>
 </head>
    <body>
   
            <header>
                <nav class="navigation">
                <div class="menubar">
                    <div><a href="MUserHome1.jsp">မူလစာမျက်နှာ</a></div>
                    <div> <a href="StartVote?action=startvote">မဲပေးခြင်း စတင်မည်</a></div>
                    <div><a href="mabout.jsp">အကြောင်းအရာ</a></div>
                    <div><a href="mconcact1.jsp">ဆက်သွယ်ရန်</a></div>
                    <div><a href="Msetting.jsp">Setting</a></div>
                    
                    <div style="margin-left:25px">
	                    <ul class="menu">
				            <li>ရလဒ်ကြည့်ရန်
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
					                <li><a href="ViewResult?mainTitle=<%= rs1.getString(1) %>&type=MUserHome1"><%= rs1.getString(1) %></a></li>       
					                <% } %>
					             </ul>
				        	</li>
				       </ul>
				       <% }catch (Exception e) {
			e.printStackTrace();
		}
                   %>
	        </div>
	         <div><a href="StartVote?action=logout">ထွက်မည်</a></div>
        </div>
                </nav>
          
            </header>
            
        <div class="cake-contact">
            <div class="cake-contact-row">
              
                <div class="cake-contact-col">
                   
                    <div class="info-wrap">
                        <div class="pho" ><img src="image/bg.jpg"></div>
                   <div class="pah"> <h2>ကျွန်ုပ်တို့သင့်အတွက်ရှိနေပါတယ်</h2>
                   <p>သင့်မှာ မဲပေးခြင်းနဲ့ ပက်သက်ပြီး အဆင်မပြေမှုရှိရင် သို့မဟုတ် အကြံပြုစရာများ ရှိလျှင် ကျွန်ုပ်တို့ကို ဆက်သွယ် နိုင်ပါသည်။ .</p>
                    </div>
                        <ul class="info-details" id="con" align="left">
                            <li>
                            <i class="fab fa-telegram"></i>
                            <span>Telegram:</span>
                            <a href="mailto:info@yoursite.com">action</a>
                            </li>
                        <li>
                            <i class="fa fa-phone"></i>
                            <span>Phone:</span>
                           <a href="#">09-424586474</a>
                            </li>
                        <li class="web">
                    <i class="fab fa-chrome"></i>
                    <span>Website:</span>
                    <a href="myintmyintthi761@gmail.com">myintmyintthi761@gmail.com</a>
                    </li>
                    </ul>
                   
                    

                </div>
            </div>
            </div>
   
    </body>
    </html>