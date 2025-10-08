<%-- 
    Document   : Search-Job-Result
    Created on : 20-May-2024, 4:07:54 pm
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
      
      String technology2=request.getParameter("technology1");
      String location2=request.getParameter("location1");
</jsp:scriptlet>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Job</title>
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
                    <h1>Search & apply to jobs from India's No.1 Job Site</h1><br>
                    <form action="Search-Job-Result.jsp" method="post">
                        <input type="text" name="technology1" placeholder="Technology..."  class="textfeild_Design" />
                        <input type="text"  name="location1" placeholder="Location..."  class="textfeild_Design" />
                        <input type="submit" value="Search" class="btn btn-primary first_search_button "/>
                    </form>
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
                    <jsp:scriptlet>
                        String jobid=null,job_profile="",company="",experience="",description="",date1="",time1="";
                        try
                        {
                             Connection con=DbConnection.getConnect();
                             PreparedStatement ps=con.prepareStatement("select * from jobs where job_profile LIKE '%"+technology2+"%' and job_location LIKE '%"+location2+"%'");
                             
                               
                             ResultSet rs=ps.executeQuery();
                             while(rs.next())
                             {
                                  jobid=rs.getString("id");
                                  job_profile=rs.getString("job_profile");
                                  company=rs.getString("company");
                                  experience=rs.getString("experience");
                                  description=rs.getString("description");
                                  date1=rs.getString("date1");
                                  time1=rs.getString("time1");
                    </jsp:scriptlet>
                          
                        <div class="col-md-12 job_Discription" style="border-radius: 20px;">
                            <span style="font-size: 25px;"><b> <jsp:expression> job_profile </jsp:expression> </b></span><br>
                        <img src="images/office-building.png" height="20px"/> <b><span style="color: #3333ff"> Company : </span></b> <span> <jsp:expression> company </jsp:expression> </span><br>
                        <img src="images/experience.png" height="21px"/> <b><span style="color: #3333ff"> Experience :</span> </b><span> <jsp:expression> experience </jsp:expression> </span><br>
                        <img src="images/job-description.png" height="21px">  <b> <span style="color: #3333ff"> Job-Description : </span></b><span> <jsp:expression> description </jsp:expression></span><br>
                        <img src="images/calendar.png" height="21px"><b> <span style="color: #3333ff"> Date Of Posting : </span></b><span> <jsp:expression> date1 </jsp:expression></span><br><br>
                        
                        <a href="Job-Description.jsp?jobid=<jsp:expression> jobid </jsp:expression>" > See Full Details </a><br>
                        </div>
                        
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
