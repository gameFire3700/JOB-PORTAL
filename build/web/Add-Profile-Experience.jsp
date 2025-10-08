<%-- 
    Document   : Edit-Profile-Education
    Created on : 05-May-2024, 12:29:14 pm
    Author     : ASUS
--%>

<jsp:include page="CheckCookie"></jsp:include>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:scriptlet>
             String name=(String)session.getAttribute("session_name");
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
        <title> Add About <jsp:expression> name </jsp:expression></title>
        
         <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" >
        
        <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" ></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.14.7/dist/umd/popper.min.js" ></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/js/bootstrap.min.js"></script>
        
        
        <link rel="stylesheet" type="text/css" href="css/style.css" />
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
                        <h2 style="font-family:Times New Roman, Times, serif;">Add Experience Details </h2><br>
                        <form action="AddExperienceDetails" method="POST" >
                            <h4><b><jsp:expression> name </jsp:expression></b>  (<jsp:expression> session.getAttribute("session_email") </jsp:expression>)</h4><br><br>
                            Company: <br>  <input type="text" placeholder="TCS" name="company1" class="textfeild_Design" /><br><br>
                            Location: <br> <input type="text" placeholder="Eg. Delhi" name="location1" class="textfeild_Design" /><br><br>
                            Year : <br> <input type="text" placeholder="Eg. 2021-2025" name="year1" class="textfeild_Design" /><br><br>
                            Title : <br> <input type="text" placeholder=" Eg.Sr. Java Developer" name="jobtitle1"  class="textfeild_Design" /><br><br>
                            Description: <br><textarea placeholder="Your Certification and Achivement" name="description1" class="textarea_Design" ></textarea><br><br>
                            <input type="submit" value="Add Experience" class="btn btn-primary">
                        </form>
                    </div>
                </div>
            </div>
            <div class="col-md-2" style="background-color:#A0AECD; margin-top:2px;"></div>
        </div>
        
        <jsp:include page="Footer.jsp"/>
        
    </body>
</html>
