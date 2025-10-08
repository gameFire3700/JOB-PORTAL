<%-- 
    Document   : About-Us
    Created on : 21-May-2024, 12:08:34 pm
    Author     : sudhanshu
--%>

<jsp:include page="CheckCookie"></jsp:include>

<%@page import="com.sudhanshu.connection.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Connection" %>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.ResultSet" %> 


<jsp:scriptlet>
      String email=(String)session.getAttribute("session_email");
</jsp:scriptlet>



<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>India Leading Job Portal</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" >
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" ></script>
        
        
        <link rel="stylesheet" type="text/css" href="css/style.css" />
        
    </head>
    <body>
        <div class="container-fluid" >
            <jsp:scriptlet>
                if(email ==null ? email ==null : email.trim().equals("null"))
                {
            </jsp:scriptlet>
                  <jsp:include page="Header.jsp"></jsp:include>
            <jsp:scriptlet>
                }
               else
             {
</jsp:scriptlet>
                  <jsp:include page="ProfileHeader.jsp"></jsp:include>
            
             <jsp:scriptlet>
             } 

            </jsp:scriptlet>
            <jsp:include page="Menubar.jsp"></jsp:include>
            
            
            <!-- Search Job Division Start  -->
            <div class="row job_search_div" style="background-color:#9CC3D5FF; " />
                <div class="col-md-2"></div>
                <div class="col-md-8 job_search_div">
                    <h1>About Job Portal  </h1><br>
                    
                </div>
                <div class="col-md-2"></div>
            </div>
            
            <!-- Search Job Division close  -->
            
            <div class="row">
                <div class="col-md-3 All_link_decoration" style="background-color:#A0AECD; margin-top:2px; font-family:Times New Roman, Times, serif;"/>
                    <ul style="list-style: none;">
                        <li ><a href=""> <img src="images/tcs.png" height="110px"style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/wipro.jpg" height="85px" style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/infosys.png" height="105px" style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/amazon.jpg" height="150px" style="border-radius:20px;"/></a></li><br>
                        <li><a href=""> <img src="images/google.webp" height="150px" style="border-radius:20px;"/></a></li><br>
                        <li><a href=""> <img src="images/microsoft.avif" height="150px" style="border-radius:20px;"/> </a></li><br>
                    </ul>
                </div>
                <div class="col-md-6" style="background-color: #E1F2F7; margin-top: 2px; ">
                    <div class="row" style="font-family:Times New Roman, Times, serif;">
                        <h2  style = "text-align: center" /><b> This Is About Section Of The Website </b></p><br>
                        
                        <h2> Our Mission </h2>
                        <ul>
                            <li>  To Provide A Efficient Way To Search A job </li>
                            <li> To Provide A Efficient Way To Search A job</li>
                            <li> To Provide A Effecient Way To Search A job</li>
                            <li> To Provide A Effecient Way To Search A job</li>
                        </ul><br><br>
                        
                        
                        <h2>Our Core Values</h2>
                        <p>This Is our Core Values And  </p>
                        
                        <h2>Our Team Memember </h2>
                        <p>Our Team Memembes</p>
                        
                    </div>
                </div>
                <div class="col-md-3 All_link_decoration" style="background-color: #A0AECD; margin-top: 2px; font-family:Times New Roman, Times, serif;">
                    <ul style="list-style: none;" >
                        <li ><a href=""><img src="images/tcs.png" height="110px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""><img src="images/wipro.jpg" height="85px" style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""><img src="images/infosys.png" height="105px"style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/amazon.jpg" height="150px"style="border-radius:25px;"/></a></li><br>
                        <li><a href=""> <img src="images/google.webp" height="150px"style="border-radius:20px;"/></a></li><br>
                        <li><a href=""> <img src="images/microsoft.avif" height="150px"style="border-radius:20px;"/> </a></li><br>
                    </ul>
                </div>
            </div>
            <jsp:include page="Footer.jsp"></jsp:include>
        </div>     
    </body>
</html>
