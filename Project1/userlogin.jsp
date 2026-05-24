<html>
    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width,initial-scale=1-0">
        <title>Online Voting Page</title>
        <link rel="stylesheet" href="userhome2.css">
        <style>
        img.background {
  width: 100%;
  height:100%;
  position: absolute;
  left: 0px;
  top: 0px;
  z-index: -1;
 
}
        </style>
        </head>
        <body>
            
     <img class="background" src="image/login.jpg">
            <div class="wrapper">
             <span class="icon-close">
                <ion-icon name="close"></ion-icon>
             </span>
                <div class="form-box login">
                    <form method=get action=userlogin>
                    <h2>Login</h2>
                   <h3>${MSG}</h3>
                        <div class="input-box" >
                            <span class="icon"></span>
                            <input type="text"  name="name">
                            <label>Account Name</label>
                        </div>
                        <div class="input-box" >
                            <span class="icon"><span>
                            <input type="password"  name="password">
                            <label>Password</label>
                        </div>
                        <div>
                           
                            <button type=submit class="btn" value="login" name="btn">Login</button>
                            
                             <div class="remember-forgot">
                                <label><a href="MUnuserhome.jsp">GUEST</a></label>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
            
</body>
</html>