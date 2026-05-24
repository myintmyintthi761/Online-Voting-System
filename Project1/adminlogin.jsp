
<html>

<head>
    <title>Admin Login</title>
    <link rel="stylesheet" href="login.css">
    <style>
    img.background {
  width: 100%;
  height:100%;
  position: absolute;
  left: 0px;
  top: 0px;
  z-index: -1;
    </style>
</head>
<body><img class="background" src="image/login.jpg">	

    <div class="container">
     
        <div class="main">  	
            <input type="checkbox" id="chk">
            <div class="login">
                <form class="form" method="post" action="login">
                    <label for="chk">Admin</label>
                    <p>${MSG}</p>
                    <input class="input" type="name" name="name" placeholder="Enter your Name" required>
                    <input class="input" type="email" name="email" placeholder="Enter your Email" required>
                    <input class="input" type="password" name="pswd" placeholder="Enter your Password" required>
            
                    <button>Login</button>
                </form>
            </div>
        </div>
    </div>
          
</body>
</html>