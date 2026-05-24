<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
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
            font-size: 1.5rem;
        letter-spacing:2px;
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
   font-size: 1.5rem;
   font-weight: bold;
    }
    </style>
</head>
    <body>
    <img class="background" src="image/p4.jpg">
            <header>
                <nav class="navigation">
                <div class="menubar">
                    <div><a href="MUserHome1.jsp">မူလစာမျက်နှာ</a></div>
                    <div> <a href="StartVote?action=Mstartvote">မဲပေးခြင်း စတင်မည်</a></div>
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
    <img class="background" src="image/p4.jpg">
   <div class="ph"><div class="pp" >
        <p>
            ကျွန်ုပ်တို့သည်ကွန်ပျူတာတက္ကသိုလ်မုံရွာတွင်ပညာသင်ကြားနေသူများဖြစ်ပါသည်။
            ကျွန်ုပ်တို့သည်ကွန်ပျူတာမေဂျာဖြင့်ဒုတိယနှစ် semester (II) တွင်သင်ကြားနေပါသည်
            ၂၀၂၄ တွင် ကျွန်ုပ်တို့တက္ကသိုလ်၏မဲပေးခြင်းအတွက်ဤစနစ်ကိုဖန်တီးခဲ့ပါသည်။
            ဤစနစ်သည် တက္ကသိုလ်များတွင်သာမကအခြားသောအဖွဲ့အစည်းများအတွက်လည်းအသုံးဝင်ပါလိမ့်မည်။
            မဲပေးခြင်းစနစ်အတွက် အသုံးပြုရလွယ်ကူစေရန်၊အချိန်ကုန်သက်သာစေရန် နှင့် မဲအရေအတွက်လိမ်ညာမှုမရှိစေရန် ရည်ရွယ်ထားခြင်းဖြစ်ပါသည်။
        </p></div>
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