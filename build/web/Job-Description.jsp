<%-- 
    Document   : Job-Description
    Created on : 18-May-2024, 6:28:00 pm
    Author     : ASUS
--%>
<jsp:include page="CheckCookie"></jsp:include>

<%@page import="com.sudhanshu.connection.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Connection" %>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.ResultSet" %> 

<jsp:declaration>
    String jobid=null;
</jsp:declaration>
<jsp:scriptlet>
     String email=(String)session.getAttribute("session_email");
     String jobid=request.getParameter("jobid");
     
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
                <ul style="list-style: none;">
                        <li ><a href=""> <img src="images/tcs.png" height="110px"style="border-radius:20px;" /> </a></li><br>
                        <li><a href=""> <img src="images/wipro.jpg" height="85px" style="border-radius:20px;" /> </a></li><br>
                        <li><a href=""> <img src="images/infosys.png" height="105px" style="border-radius:20px;" /> </a></li><br>
                        <li><a href=""> <img src="images/amazon.jpg" height="150px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""> <img src="images/google.webp" height="150px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""> <img src="images/microsoft.avif" height="150px" style="border-radius:20px;" /> </a></li><br>
                    </ul>
                </div>
                <div class="col-md-6" style="background-color: #E1F2F7; margin-top: 2px; ">
                    <div class="row" style="font-family:Times New Roman, Times, serif;">
                        
                    <jsp:scriptlet>
                        String job_profile=null,company=null,experience=null,description=null,date1=null,time1=null,salary=null,no_of_opening=null,job_location=null,time_venue=null,c_email=null,c_person_name=null,c_person_profile=null,c_person_no=null;
                        try
                        {
                             Connection con=DbConnection.getConnect();
                             PreparedStatement ps=con.prepareStatement("select * from jobs where id=?");
                             ps.setString(1, jobid);
                               
                             ResultSet rs=ps.executeQuery();
                             if(rs.next())
                             {
                                  
                                  job_profile=rs.getString("job_profile");
                                  company=rs.getString("company");
                                  experience=rs.getString("experience");
                                  description=rs.getString("description");
                                  date1=rs.getString("date1");
                                  salary=rs.getString("salary");
                                  no_of_opening=rs.getString("no_of_opening");
                                  job_location=rs.getString("job_location");
                                  time_venue=rs.getString("time_venue");
                                  time1=rs.getString("time1");
                                  c_email=rs.getString("c_email");
                                  c_person_name=rs.getString("c_person_name");
                                  c_person_profile=rs.getString("c_person_profile");
                                  c_person_no=rs.getString("c_person_no");
                               }
                             
                        }
                        catch(Exception e)
                        {
                             out.print(e);
                        }
                    </jsp:scriptlet>
                        <table class="table table-bordered  table-striped table-hover">
                            <tbody>
                            <tr>
                                <td></td>
                                <td></td>
                                <td><span style="font-size: 25px;"> <b> <jsp:expression> job_profile </jsp:expression> </b></span></td>
                            </tr> 
                            <tr>
                                <td><img src="images/office-building.png" height="20px"/></td>
                                <td><b><span style="color: #3333ff"> Company : </span></b></td>
                                <td><span> <jsp:expression> company </jsp:expression> </span><br><br></td>
                            </tr>
                            <tr>
                                <td><img src="images/experience.png" height="21px"/></td>
                                <td><b><span style="color: #3333ff"> Experience :</span> </b></td>
                                <td><span> <jsp:expression> experience </jsp:expression> </span><br><br></td>
                            </tr>
                            <tr>
                                <td><img src="images/job-description.png" height="21px"/></td>
                                <td><b> <span style="color: #3333ff"> Job-Description : </span></b></td>
                                <td><span> <jsp:expression> description </jsp:expression></span><br><br></td>
                            </tr>
                            <tr>
                                <td><img src="images/calendar.png" height="21px"/></td>
                                <td><b> <span style="color: #3333ff"> Date Of Posting : </span></b></td>
                                <td><span> <jsp:expression> date1 </jsp:expression></span><br><br></td>
                            </tr>
                            <tr>
                                <td><img src="images/time-passing.png" height="21px"/></td>
                                <td><b> <span style="color: #3333ff"> Time of Posting This Application : </span></b></td>
                                <td><span> <jsp:expression> time1 </jsp:expression></span><br><br></td>
                            </tr>
                            <tr>
                                <td><img src="images/salary.png" height="21px"/></td>
                                <td><span style="color: #3333ff"><b> Salary  : </span></b></td>
                                <td><span> <jsp:expression> salary </jsp:expression></span><br><br></td>
                            </tr>
                            <tr>
                                <td><img src="images/job-post.png" height="21px"/></td>
                                <td><span style="color: #3333ff"><b> No Of Opening Application : </span></b></td>
                                <td><span> <jsp:expression> no_of_opening </jsp:expression></span><br><br></td>
                            </tr>
                            <tr>
                                <td><img src="images/google-maps.png" height="21px"/></td>
                                <td><span style="color: #3333ff"><b> Final Job Posting : </span></b></td>
                                <td><span> <jsp:expression> job_location </jsp:expression></span><br> <br></td>
                            </tr>
                            <tr>
                                <td><img src="images/time-passing.png" height="21px"/></td>
                                <td><span style="color: #3333ff"><b> Time And Venue  : </span></b></td>
                                <td><span> <jsp:expression> time_venue </jsp:expression></span><br><br></td>
                            </tr>
                            <tr>
                                <td><b> Company Details : </b><br></td>
                                <td></td>
                                <td></td>
                            </tr>
                            <tr>
                                <td><img src="images/email.png" height="21px"/></td>
                                <td><span style="color: #3333ff"><b> Recruiter Email : </span></td>
                                <td><span> <jsp:expression> c_email </jsp:expression></span><br><br></td>
                            </tr>
                            <tr>
                                <td><img src="images/recruitment.png" height="21px"/></td>
                                <td><span style="color: #3333ff"><b> Company Recruiter Name : </span></b></td>
                                <td><span> <jsp:expression> c_person_name </jsp:expression></span><br> <br></td>
                            </tr>
                            <tr>
                                <td><img src="images/recruiter-profile.png" height="21px"/></td>
                                <td><span style="color: #3333ff"><b> Company Recruiter Profile : </span></b></td>
                                <td><span> <jsp:expression> c_person_profile </jsp:expression></span><br><br></td>
                            </tr>
                            <tr>
                                <td><img src="images/call.png" height="21px"/></td>
                                <td><span style="color: #3333ff"><b> Company Phone NO : </span></b></td>
                                <td><span> <jsp:expression> c_person_no </jsp:expression></span><br><br></td>
                            </tr>
                            <jsp:scriptlet>
                if(email ==null ? email ==null : email.trim().equals("null"))
                {
            </jsp:scriptlet>
                            <tr>
                                <td></td>
                                <td></td>
                                <td><a href="Login.jsp" class="btn btn-primary" style="border-radius: 10px;"> Login To Apply For Job</a></td>
                            </tr>
            <jsp:scriptlet>
                }
               else
             {
                  Connection con1=null;
                   try
                   {
                       con1=DbConnection.getConnect();
                       PreparedStatement ps1=con1.prepareStatement("select * from applied_jobs where email=? and job_id=?");
                       ps1.setString(1, email);
                       ps1.setString(2, jobid);
                       ResultSet rs1=ps1.executeQuery();
                       if(rs1.next())
                       {
</jsp:scriptlet>
                        <tr>
                            <td></td>
                             <td></td>
                             <td><h5 style=" color: red; padding: 3px; "> Already Applied For This Job</h5><br>
                                 <form action="DeleteApplyedJobs" method="post">
                                     <input type="hidden" value="<jsp:expression> jobid </jsp:expression>" name="jobid"/>
                                     <input type="submit" value="Delete This Application" class="btn btn-danger"/>
                                 </form>
                             </td>   
                        </tr>    
<jsp:scriptlet>   
                       }
                      else
                       {
                        
</jsp:scriptlet>
                     <tr>
                                <td></td>
                                <td></td>
                                <td>
                                    <form action="ApplyForJob" method="post">
                                         <input type="hidden" value="<jsp:expression> jobid </jsp:expression>" name="job_id"/>
                                         <input type="submit" value="Apply Now" class="btn " style="border-radius: 10px; background-color: #009900; "/></td>
                                    </form>
                      </tr>
<jsp:scriptlet>
    }
}
                   catch(Exception e)
                 {
                     out.print(e);
                 }
}
            </jsp:scriptlet>
                            
                       </tbody>
                   
                    </table>
                    </div>
                </div>
                <div class="col-md-3 All_link_decoration" style="background-color: #A0AECD; margin-top: 2px; font-family:Times New Roman, Times, serif;">
                    <ul style="list-style: none;">
                        <li><a href=""><img src="images/tcs.png" height="110px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""><img src="images/wipro.jpg" height="85px" style="border-radius:20px;" /> </a></li><br>
                        <li><a href=""><img src="images/infosys.png" height="105px" style="border-radius:20px;" /> </a></li><br>
                        <li><a href=""> <img src="images/amazon.jpg" height="150px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""> <img src="images/google.webp" height="150px" style="border-radius:20px;" /></a></li><br>
                        <li><a href=""> <img src="images/microsoft.avif" height="150px" style="border-radius:20px;" /> </a></li><br>
                    </ul>
                </div>
            </div>
            <jsp:include page="Footer.jsp"></jsp:include>
        </div>     
    </body>
</html>
