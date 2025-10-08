<%-- 
    Document   : ProfileHeader
    Created on : 01-May-2024, 10:11:10 am
    Author     : ASUS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:scriptlet>
             String name=(String)session.getAttribute("session_name");
             String profile_pic=(String)session.getAttribute("session_profilepic");
</jsp:scriptlet>             

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title> Welcome : <jsp:expression> name </jsp:expression></title>
    </head>
    <body>
      
         <div class="row header_bg ">
                    <div class="col-md-3">
                        <a href="index.jsp" style="text-decoration: none">
                            <img src="images/naukri4U.jpg" height="50" style="border-radius: 20px;"/>
                          <span class="logo_text_design">Job Portal</span>
                        </a>
                    </div>
                    
                    <div class="col-md-6" style="text-align: center;">
                        <a href="Profile.jsp" style="text-decoration: none;"><img src="profilepics/<jsp:expression>profile_pic</jsp:expression>" height="35px" style="border-radius: 20px";/>&nbsp; <span style="font-family: serif;color: #48ee4f; font-size: 22px;"><jsp:expression> name </jsp:expression></span></a>
                    </div>
                    
                    <div class="col-md-3" style=" text-align: end; font-size:20px;">
                        <a href="Logout" class="hyperlink_design" ><input type="button" value="Logout" class="btn btn-primary " style="background-color: red; border-radius: 20px; font-size: 18px;" /> </a>
                    </div>
          </div>
    
    </body>
</html>
