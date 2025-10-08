<%-- 
    Document   : Menubar
    Created on : 22-Apr-2024, 11:40:24 am
    Author     : ASUS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:scriptlet>
    String email=(String)session.getAttribute("session_email");
</jsp:scriptlet>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>MenuBar Page</title>
        
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" >
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" ></script>
        
        
        <link rel="stylesheet" type="text/css" href="css/style.css" />
    </head>
    <body>
        <div class="row menubardiv" >
            <div class="col-md-7" id="mynavbar">
                <ul>
                        <jsp:scriptlet>
                if(email ==null ? email ==null : email.trim().equals("null"))
                {
            </jsp:scriptlet>
                        <li> <a href="index.jsp">Home </a></li>
                        <li> <a href="Simple-Job-Search.jsp">Search Job </a></li>
                        <li> <a href="Companies.jsp">Companies </a></li>
                        
                    </ul>
                </div>
            <div class="col-md-5" id="mynavbar">
                <ul style="float: right" >
                    <li> <a href="About-Us.jsp">About Us </a></li>
                    <li> <a href="Contact-Us.jsp">Contact Us </a></li>
                    </ul>
            <jsp:scriptlet>
                }
               else
             {
</jsp:scriptlet>
                        <li> <a href="index.jsp">Home </a></li>
                        <li><a href="Profile.jsp"> Your Profile </a></li>
                        <li> <a href="Simple-Job-Search.jsp">Search Job </a></li>
                        <li> <a href="Companies.jsp">Companies </a></li>
                        <li> <a href="My-Applied-Jobs.jsp">My Applied Jobs </a></li>
                        
                    </ul>
                </div>
                <div class="col-md-5" id="mynavbar">
                    <ul style="float: right">
                        <li> <a href="About-Us.jsp">About Us </a></li>
                        <li> <a href="Contact-Us.jsp">Contact Us </a></li>
                        
                    </ul>
            
             <jsp:scriptlet>
             } 

            </jsp:scriptlet>
                </div>                
             </div>
    </body>
</html>
