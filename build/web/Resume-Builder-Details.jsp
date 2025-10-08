<%-- 
    Document   : Resume-Builder-Details
    Created on : 15-May-2024, 6:36:19 pm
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
             String name=(String)session.getAttribute("session_name");
             String email=(String)session.getAttribute("session_email");
             String profile_pic=(String)session.getAttribute("session_profilepic");
            
</jsp:scriptlet>
<jsp:scriptlet>
    if(name==null || name.equals(""))
    {
           response.sendRedirect("Login.jsp");
    }
</jsp:scriptlet>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title> Resume Build For You<jsp:expression> name </jsp:expression></title>
        
         <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" >
        
        <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" ></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.14.7/dist/umd/popper.min.js" ></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/js/bootstrap.min.js"></script>
        
        <link rel="stylesheet" type="text/css" href="css/style.css" />
        <style>
            .textfield_width
            {
                width: 500px;
            }
        </style>
    </head>
    <body>
        
        <jsp:include page="ProfileHeader.jsp"/>
        <jsp:include page="Menubar.jsp"/>
        
        <div class="row">
            <div class="col-md-2" style="background-color:#A0AECD; margin-top:2px;"></div>
            <div class="col-md-8" style="background-color: #E1F2F7; margin-top: 2px; font-family:Times New Roman, Times, serif;">
                <div class="row job_Discription" style="border-radius: 10px;" >
                    <div class="col-md-2">
                        <img src="profilepics/<jsp:expression>profile_pic</jsp:expression>" height="90px" style="border-radius: 50px;"/>
                    </div>
                    <div class="col-md-10">
                        <h2  style="font-family:Times New Roman, Times, serif;  margin-left: 150px; color: #0000ff" > Build Your Resume </h2><br>
                        <form action="ResumeBuilder" method="POST" >
                          <b>Name:</b><br> <input type="text" placeholder="Your Name" value="<jsp:expression> name </jsp:expression>" name="name1" class="textfeild_Design textfield_width" readonly="" /> &nbsp;&nbsp;&nbsp;<a href="Edit-Profile-About.jsp"><img src="images/pencil.svg" style=" height:15px;" /></a><br><br>
                          <b>Email:</b> <br> <input type="text" placeholder="Your Email" value="<jsp:expression> email </jsp:expression>" name="email1" class="textfeild_Design textfield_width" readonly=""/><br><br>
                             <b>Address:</b> <br><textarea placeholder="Address" name="address1" class="textfeild_Design textfield_width"></textarea><br><br>
                             <b>Career Objective:</b> <br><textarea placeholder="Career Objective" name="career1" class="textfeild_Design textfield_width"></textarea><br><br>
                             
                             <b> Education Details~ </b> 
                             <table class="table table-bordered  table-striped table-hover">
                                 <thead>
                                   <tr>
                                     <th> School/College </th>
                                     <th> Year of Passing </th>
                                     <th> Degree </th>
                                     <th> Grade  </th>
                                     <th> Edit-Education-Details </th>
                                  </tr>
                                 </thead>
                             <jsp:scriptlet>
                                 String school="",year="",grade="",degree="",id="";
                                 try
                                 {
                                    Connection con=DbConnection.getConnect();
                                    PreparedStatement ps=con.prepareStatement("select * from education_detials where email=?");
                                    ps.setString(1, email);
                                    ResultSet rs=ps.executeQuery();
                                    while(rs.next())
                                    {
                                         id=rs.getString("id");
                                         school=rs.getString("school");
                                         year=rs.getString("year");
                                         degree=rs.getString("degree");
                                         grade=rs.getString("grade");
                                         
                             </jsp:scriptlet>
                                 <tbody>
                                 <tr>
                                     <td ><jsp:expression> school </jsp:expression> </td>
                                     <td><jsp:expression> year </jsp:expression></td>
                                     <td><jsp:expression> degree </jsp:expression></td>
                                     <td><jsp:expression> grade </jsp:expression></td>
                                     <td> <a href="Edit-Profile-Education.jsp?id=<jsp:expression>id</jsp:expression>"><img src="images/pencil2.svg" style="height:15px;" /></a> </td>
                                 </tr>
                                </tbody> 
                             <jsp:scriptlet>
                                    }
                                 }
                                 catch(Exception e)
                                 {
                                     e.printStackTrace();
                                 }
                             </jsp:scriptlet><br><br>
                             </table>
                                 
                             <b>Experience Details ~</b><br><br>
                             <table class="table table-bordered  table-striped table-hover">
                                 <thead>
                                   <tr>
                                     <th> Company </th>
                                     <th> Location </th>
                                     <th> Year </th>
                                     <th> Job-Title </th>
                                     <th> Edit-Experience-Details </th>
                                  </tr>
                                 </thead>
                             
                             <jsp:scriptlet>
                                 String company="",location="",yearr="",job_title="",id1="";
                                 try
                                 {
                                    Connection con=DbConnection.getConnect();
                                    PreparedStatement ps=con.prepareStatement("select * from experience_details where email=?");
                                    ps.setString(1, email);
                                    ResultSet rs=ps.executeQuery();
                                    while(rs.next())
                                    {
                                         id1=rs.getString("id");
                                         company=rs.getString("company");
                                         location=rs.getString("location");
                                         yearr=rs.getString("year");
                                         job_title=rs.getString("job_title");
                                         
                             </jsp:scriptlet> 
                                 <tbody>
                                 <tr>
                                     <td ><jsp:expression>company </jsp:expression> </td>
                                     <td><jsp:expression> location </jsp:expression></td>
                                     <td><jsp:expression> yearr </jsp:expression></td>
                                     <td><jsp:expression> job_title </jsp:expression></td>
                                     <td> <a href="Edit-Profile-Experience.jsp?id=<jsp:expression> id1 </jsp:expression>"><img src="images/pencil2.svg" style="height:15px;" /></a> </td>
                                 </tr>
                                </tbody> 
                                 
                             <jsp:scriptlet>
                             
                                    }
                                 }
                                 catch(Exception e)
                                 {
                                     e.printStackTrace();
                                 }
                             </jsp:scriptlet>
                                     </table>   
                             <br><br>
                            <b>Hobbies : </b> <br> <textarea name="hobbies1" placeholder="Your Hobby" class="textfeild_Design textfield_width"></textarea><br><br>
                            <b>Personal Details:</b><br>
                            <b>Date of Birth: </b><br> <input type="date" name="dob1" placeholder="Date Of Birth" class="textfeild_Design"/><br><br>
                            <b>Gender and Marital Status:</b><br> <input type="text" name="gender1" placeholder="Gender and Marital Status" class="textfeild_Design" /><br><br>
                            <b>Language Proficiency :</b><br> <input type="text"  name="language1" placeholder="Language Proficiency" class="textfeild_Design" /><br><br>
                            
                            <input type="submit" value="Build My Resume" class="btn btn-primary" style="border-radius: 15px; border: 1px solid #666666;">
                        </form>
                    </div>
                </div>
            </div>
            <div class="col-md-2" style="background-color:#A0AECD; margin-top:2px;"></div>
        </div>
        
        <jsp:include page="Footer.jsp"/>
        
    </body>
</html>
