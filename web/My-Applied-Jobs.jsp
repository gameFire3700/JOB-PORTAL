<%-- 
    Document   : My-Applied-Jobs
    Created on : 19-May-2024, 2:42:05 pm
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
                <ul style="list-style: none">
<!--                        <li ><a href=""> <img src="images/tcs.png" height="110px" style="border-radius:20px;" /> </a></li><br>
                        <li><a href=""> <img src="images/wipro.jpg" height="85px" style="border-radius:20px;" /> </a></li><br>
                        <li><a href=""> <img src="images/infosys.png" height="105px" style="border-radius:20px;" /> </a></li><br>
                        <li><a href=""> <img src="images/amazon.jpg" height="150px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""> <img src="images/google.webp" height="150px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""> <img src="images/microsoft.avif" height="150px" style="border-radius:20px;" /> </a></li><br>-->
                    </ul>
                </div>
                <div class="col-md-6" style="background-color: #E1F2F7; margin-top: 2px; ">
                    <h2 style="font-family: sans-serif ; text-align: center;"> Your Applied Job List </h2>
                    <div class="row" style="font-family:Times New Roman, Times, serif;">
                    <jsp:scriptlet>
                        String jobid=null,job_profile="",company="",experience="",description="",date1="",time1="";
                        Connection con1=null;
                        try
                        {
                             con1=DbConnection.getConnect();
                             PreparedStatement ps=con1.prepareStatement("select * from applied_jobs where email=?");
                             ps.setString(1, email);
                               
                             ResultSet rs=ps.executeQuery();
                             while(rs.next())
                             {
                                  jobid=rs.getString("job_id");
                                  
                                  PreparedStatement ps2=con1.prepareStatement("select * from jobs where id=?");
                                  ps2.setString(1, jobid);
                                  ResultSet rs2=ps2.executeQuery();
                                  while(rs2.next())
                                  {
                                     
                                  job_profile=rs2.getString("job_profile");
                                  company=rs2.getString("company");
                                  experience=rs2.getString("experience");
                                  description=rs2.getString("description");
                                  date1=rs2.getString("date1");
                                  time1=rs2.getString("time1");
                  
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
                             
                        }
                        catch(Exception e)
                        {
                             out.print(e);
                        }
                    </jsp:scriptlet>
                    </div>
                </div>
                <div class="col-md-3 All_link_decoration" style="background-color: #A0AECD; margin-top: 2px; font-family:Times New Roman, Times, serif;">
                    <ul style="list-style: none">
<!--                        <li><a href=""><img src="images/tcs.png" height="110px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""><img src="images/wipro.jpg" height="85px" style="border-radius:20px;" /> </a></li><br>
                        <li><a href=""><img src="images/infosys.png" height="105px" style="border-radius:20px;" /> </a></li><br>
                        <li><a href=""> <img src="images/amazon.jpg" height="150px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""> <img src="images/google.webp" height="150px"style="border-radius:20px;" /></a></li><br>
                        <li><a href=""> <img src="images/microsoft.avif" height="150px" style="border-radius:20px;" /> </a></li><br>-->
                    </ul>
                </div>
            </div>
            <jsp:include page="Footer.jsp"></jsp:include>
        </div>     
    </body>
</html>

