<%-- 
    Document   : Edit-Profile-About
    Created on : 03-May-2024, 6:42:59 pm
    Author     : ASUS
--%>

<jsp:include page="CheckCookie"></jsp:include>
    
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:scriptlet>
             String name=(String)session.getAttribute("session_name");
             String email=(String)session.getAttribute("session_email");
             String gender=(String)session.getAttribute("session_gender");
             String city=(String)session.getAttribute("session_city");
             String field=(String)session.getAttribute("session_field");
             String title=(String)session.getAttribute("session_title");
             if(title==null || title.equals(""))
             {
                  title="";
             }
             
             String skills=(String)session.getAttribute("session_skills");
             if(skills==null || skills.equals(""))
             {
                    skills="";
             }
</jsp:scriptlet>

<jsp:scriptlet>
    if(name==null || name.equals(""))
    {
           response.sendRedirect("Login.jsp");
    }
    String profile_pic=(String)session.getAttribute("session_profilepic");
    
</jsp:scriptlet>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title> Edit About <jsp:expression> name </jsp:expression></title>
        
         <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" >
        
        <script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" ></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.14.7/dist/umd/popper.min.js" ></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/js/bootstrap.min.js"></script>
        
        <link rel="stylesheet" type="text/css" href="css/style.css" />
        
        <script>
           function ChangeGender()
           {
               document.getElementById('changegendertf').value=document.getElementById('changegender').value;
           }
           function ChangeCity()
           {
               document.getElementById('changecitytf').value=document.getElementById('changecity').value;
           }
        </script>
        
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
                        <h2 style="font-family:Times New Roman, Times, serif;" > Edit Personal Details </h2>
                        <form action="EditProfileAbout" method="POST" >
                            <h4><b><jsp:expression> name </jsp:expression></b> (<jsp:expression> session.getAttribute("session_email") </jsp:expression>)</h4><br><br>
                            <input type="text" value="<jsp:expression> name </jsp:expression>" name="name1" class="textfeild_Design" placeholder="Enter Name" /><br><br>
                            <input id="changegendertf" type="text" value="<jsp:expression> gender </jsp:expression>" name="gender1" class="textfeild_Design" placeholder="Select Gender" readonly="" />
                            <select id="changegender" onchange="ChangeGender()">
                                <option disabled="">Select Gender</option>
                                <option>Male</option>
                                <option>Female</option>
                            </select>
                            <br><br>
                            <input id="changecitytf" type="text" value="<jsp:expression> city </jsp:expression>" name="city1" class="textfeild_Design" placeholder="Select City" readonly="" />
                            <select id="changecity" onchange="ChangeCity()">
                                <option disabled="">Select City</option>
                                <option value="Indore">Indore</option>
                                <option value="Hyderabad">Hyderabad</option>
                                <option value="Gurugram">Gurugram</option>
                                <option value="Mumbai">Mumbai</option>
                            </select>
                            <br><br>
                            <input type="text" value="<jsp:expression> title </jsp:expression>" name="title1"  class="textfeild_Design" placeholder="Profile Title"/><br><br>
                            <textarea  placeholder="Skills" class="textarea_Design" name="skills1"> <jsp:expression> skills </jsp:expression></textarea><br><br>
                            <input type="submit" value="Update" class="btn btn-danger">
                        </form>
                    </div>
                </div>
            </div>
            <div class="col-md-2" style="background-color:#A0AECD; margin-top:2px;"></div>
        </div>
        
        <jsp:include page="Footer.jsp"/>
        
    </body>
</html>
