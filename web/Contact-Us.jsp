<%-- 
    Document   : Contact-Us
    Created on : 21-May-2024, 1:17:38 pm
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
      String name=(String)session.getAttribute("session_name");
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
            
            <div class="row">
                <div class="col-md-3 All_link_decoration" style="background-color:#A0AECD; margin-top:2px; font-family:Times New Roman, Times, serif;"/>
                    
                </div>
            <jsp:scriptlet>
               if(email ==null ? email ==null : email.trim().equals("null"))
               {
            </jsp:scriptlet>
                <div class="col-md-6 reg_dev_design" style="background-color: #E1F2F7; margin-top: 2px; text-align: center ">
                   
                        <form method="POST" action="ContactUs">
                               <br><h1>Contact US</h1><br>
                               <input type="text" placeholder="Enter Name" name="name1"  class="reg_testfeild_design"/><br><br><br>
                               <input type="text" placeholder="Enter Email" name="email1"  class="reg_testfeild_design"/><br><br><br>
                               <input type="text" placeholder="Enter Subject" name="subject1"  class="reg_testfeild_design"/><br><br><br>
                               <textarea placeholder=" Enter Message" name="message1"  style="padding: 6px 50px;width: 400px;height: 100px;border-radius: 10px;border: 1px solid gray;"></textarea><br><br>
                               
                                <input type="submit" value="Send" class="btn btn-primary"/><br><br>
                        </form> 
                </div>
              <jsp:scriptlet>
                  }
                    else
                  {
              </jsp:scriptlet>
                     <div class="col-md-6 reg_dev_design" style="background-color: #E1F2F7; margin-top: 2px; text-align: center ">
                   
                        <form method="POST" action="ContactUs">
                               <br><h1>Contact US</h1><br>
                               <input type="text" placeholder="Enter Name" name="name1" value="<jsp:expression> name </jsp:expression>" class="reg_testfeild_design" readonly=""/><br><br><br>
                        <input type="text" placeholder="Enter Email" name="email1" value="<jsp:expression> email </jsp:expression>" class="reg_testfeild_design" readonly="" /><br><br><br>
                               <input type="text" placeholder="Enter Subject" name="subject1"  class="reg_testfeild_design"/><br><br><br>
                               <textarea placeholder=" Enter Message" name="message1" style="padding: 6px 50px;width: 400px;height: 100px;border-radius: 10px;border: 1px solid gray;"></textarea><br><br>
                               
                                <input type="submit" value="Send" class="btn btn-primary"/><br><br>
                        </form> 
                </div>
                               <jsp:scriptlet>
                                   }
                               </jsp:scriptlet>
                
                <div class="col-md-3 All_link_decoration" style="background-color: #A0AECD; margin-top: 2px; font-family:Times New Roman, Times, serif;">
                    
                </div>
            </div>
                               <div class="row">
                                   <div class="col-md-2">
                                       
                                   </div>
                                   <div class="col-md-8">
                                       <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d152196.821480282!2d75.8446869482632!3d22.706944024235064!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3962fcad1b410ddb%3A0x96ec4da356240f4!2sIndore%2C%20Madhya%20Pradesh!5e0!3m2!1sen!2sin!4v1716289516010!5m2!1sen!2sin" width="100%" height="300" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
                                   </div>
                                   <div class="col-md-2">
                                       
                                   </div>
                               </div>
            <jsp:include page="Footer.jsp"></jsp:include>
        </div>     
    </body>
</html>
