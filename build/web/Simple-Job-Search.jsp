<%-- 
    Document   : Simple-Job-Search
    Created on : 19-May-2024, 7:54:58 pm
    Author     : ASUS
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
        <title>Job Portal Website</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" >
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" ></script>
        
        
        <link rel="stylesheet" type="text/css" href="css/style.css" />
        <script>
            function JobSearchByTech(tech)
            {
                //alert(tech);
                
                //1. create an xml http request Object
                var obj;
                if(window.XMLHttpRequest)
                {
                    
                     obj=new XMLHttpRequest(); //for latest Version
                }
                else
                {
                     obj=new ActiveXObject("Microsoft.XMLHTTP"); //for old version
                }
                
                //2. Specify The Request
                obj.open("POST","JobSearchByTechnology?technology="+tech, true);
                
                //3. Send the Request to the Server
                obj.send();
                
                //4.calls the function when readyState Property change 
                obj.onreadystatechange = function()
                {
                    if(obj.readyState === 4 && obj.status === 200)
                    {
                       document.getElementById('responseGenerated').innerHTML = obj.responseText;
                    }
                    
                };
            }
                function JobSearchByLocation(location)
                {
                    
                    //1. create an xml http request Object
                var obj2;  
                if(window.XMLHttpRequest)
                {
                    
                     obj2=new XMLHttpRequest(); //for latest Version
                }
                else
                {
                     obj2=new ActiveXObject("Microsoft.XMLHTTP"); //for old version
                }
                
                //2. Specify The Request
                obj2.open("POST","JobSearchByLocation?location="+location, true);
                
                //3. Send the Request to the Server
                obj2.send();
                
                //4.calls the function when readyState Property change 
                obj2.onreadystatechange = function()
                {
                    if(obj2.readyState === 4 && obj2.status === 200)
                    {
                       document.getElementById('responseGenerated').innerHTML = obj2.responseText;
                    }
                    
                };
                }
            
        </script>
        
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
                    <h1>Search & apply to jobs from India's No.1 Job Site</h1><br>
                    <input type="text" placeholder="Serch by Technology..."  class="textfeild_Design" onkeyup="JobSearchByTech(this.value)"/><br><br>
                    OR <br><br>
                    <input type="text" placeholder="Search By Location..."  class="textfeild_Design" onkeyup="JobSearchByLocation(this.value)"/><br>
                   
                </div>
                <div class="col-md-2"></div>
            </div>
            
            <!-- Search Job Division close  -->
            
            <div class="row">
                <div class="col-md-3 All_link_decoration" style="background-color:#A0AECD; margin-top:2px; font-family:Times New Roman, Times, serif;"/>
                    <ul style="list-style: none;">
<!--                        <li ><a href=""> <img src="images/tcs.png" height="110px"style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/wipro.jpg" height="85px" style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/infosys.png" height="105px" style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/amazon.jpg" height="150px" style="border-radius:20px;"/></a></li><br>
                        <li><a href=""> <img src="images/google.webp" height="150px" style="border-radius:20px;"/></a></li><br>
                        <li><a href=""> <img src="images/microsoft.avif" height="150px" style="border-radius:20px;"/> </a></li><br>-->
                    </ul>
                </div>
                <div class="col-md-6" style="background-color: #E1F2F7; margin-top: 2px; ">
                   
                    <span id="responseGenerated" style="font-family: cursive; "> No Result Found</span>
                   
                </div>
                <div class="col-md-3 All_link_decoration" style="background-color: #A0AECD; margin-top: 2px; font-family:Times New Roman, Times, serif;">
                    <ul style="list-style: none;" >
<!--                        <li ><a href=""><img src="images/tcs.png" height="110px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""><img src="images/wipro.jpg" height="85px" style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""><img src="images/infosys.png" height="105px"style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/amazon.jpg" height="150px"style="border-radius:25px;"/></a></li><br>
                        <li><a href=""> <img src="images/google.webp" height="150px"style="border-radius:20px;"/></a></li><br>
                        <li><a href=""> <img src="images/microsoft.avif" height="150px"style="border-radius:20px;"/> </a></li><br>-->
                    </ul>
                </div>
            </div>
            <jsp:include page="Footer.jsp"></jsp:include>
        </div>     
    </body>
</html>
