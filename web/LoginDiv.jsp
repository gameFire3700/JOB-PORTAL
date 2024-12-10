<%-- 
    Document   : LoginDiv
    Created on : 25-Apr-2024, 8:09:24 pm
    Author     : ASUS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Div Page</title>
        
        
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" >
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" ></script>
        
        <link rel="stylesheet" type="text/css" href="css/style.css" />
    </head>
    <body>
         <div class="row">
                <div class="col-md-3" style="background-color: #A0AECD;">

                </div>
             <div class="col-md-6 reg_dev_design" style="text-align: center;">
                    <form method="POST" action="login">
                        <br><h1>Login Here</h1><br>
                        <input type="text" placeholder="Enter Email" name="email1" class="reg_testfeild_design"/><br><br><br>
                        <input type="password" placeholder="Enter Password" name="pass1" class="reg_testfeild_design"/><br><br><br>
                         <input type="checkbox" name="rememberme1" value="rememberme" />Remember Me <br><br>
                        <input type="submit" value="Login" class="btn btn-success"/><br><br>
                    </form>    
               </div>
               <div class="col-md-3" style="background-color: #A0AECD;">

               </div>
         </div>

                
    </body>
</html>
