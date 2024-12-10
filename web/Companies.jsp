<%-- 
    Document   : Companies
    Created on : 21-May-2024, 10:50:21 am
    Author     : Sudhanshu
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
        <title> Companies </title>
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
            
            <div class="row">
                <div class="col-md-3 All_link_decoration" style="background-color:#A0AECD; margin-top:2px; font-family:Times New Roman, Times, serif;"/>
                   <ul style="list-style: none;">
                        <li ><a href=""> <img src="images/tcs.png" height="110px"style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/wipro.jpg" height="85px" style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/infosis.jpg" height="150px" style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/Amazon1.png" height="160px" style="border-radius:25px;"/></a></li><br>
                        <li><a href=""> <img src="images/google.webp" height="150px" style="border-radius:20px;"/></a></li><br>
                        <li><a href=""> <img src="images/microsoft.avif" height="150px" style="border-radius:20px;"/> </a></li><br>
                    </ul> 
                </div>
                <div class="col-md-6" style="background-color: #E1F2F7; margin-top: 2px; ">
                    <div class="row" style="font-family:Times New Roman, Times, serif;">
                        <b><h3 style="text-align: center; font-family: sans-serif;">Our Collabaration And Partner </h3></b>
                    <jsp:scriptlet>
                        
                        String c_id="",c_name="",c_email="",c_logo="",c_phoneno="";
                        try
                        {
                             Connection con=DbConnection.getConnect();
                             PreparedStatement ps=con.prepareStatement("select * from company_register");
                             
                               
                             ResultSet rs=ps.executeQuery();
                             while(rs.next())
                             {
                                  c_id=rs.getString("id");
                                  c_name=rs.getString("c_name");
                                  c_email=rs.getString("c_email");
                                  c_logo=rs.getString("c_logo");
                                  c_phoneno=rs.getString("c_phoneno");
                    </jsp:scriptlet>
                          
                        <div class="col-md-12 job_Discription" style="border-radius: 20px;">
                            <div class="row">
                                <div class="col-md-2">
                                    <img src="company_logo/<jsp:expression>c_logo</jsp:expression>" : height="90px"/>
                                </div>
                                <div class="col-md-10">
                                    <span style="font-size: 25px;"><b> <jsp:expression> c_name </jsp:expression> </b></span>(<span style="font-size: 20px;"><b><jsp:expression> c_email </jsp:expression></b></span>)<br><br>
                                   <img src="images/call.png" height="21px"/><b>Phone No:</b><jsp:expression> c_phoneno </jsp:expression><br><br>
                                   <a href="Company-Jobs.jsp?c_email=<jsp:expression> c_email </jsp:expression>" > See All Jobs From This Company </a><br>
                                </div>
                            </div>
                        </div> <br>
                        
                    <jsp:scriptlet>
                             }
                             
                        }
                        catch(Exception e)
                        {
                             e.printStackTrace();
                        }
                    </jsp:scriptlet>
                    </div>
                </div>
                <div class="col-md-3 All_link_decoration" style="background-color: #A0AECD; margin-top: 2px; font-family:Times New Roman, Times, serif;">
                     <ul style="list-style: none;">
                        <li ><a href=""> <img src="images/tcs.png" height="110px"style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/wipro.jpg" height="85px" style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/infosis.jpg" height="150px" style="border-radius:20px;"/> </a></li><br>
                        <li><a href=""> <img src="images/Amazon1.png" height="160px" style="border-radius:25px;"/></a></li><br>
                        <li><a href=""> <img src="images/google.webp" height="150px" style="border-radius:20px;"/></a></li><br>
                        <li><a href=""> <img src="images/microsoft.avif" height="150px" style="border-radius:20px;"/> </a></li><br>
                    </ul>
                </div>
            </div>
            <jsp:include page="Footer.jsp"></jsp:include>
        </div>     
    </body>
</html>
