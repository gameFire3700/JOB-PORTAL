<jsp:include page="CheckCookie"></jsp:include>
    
<%@page contentType="text/html" pageEncoding="UTF-8"%>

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
        <title> Edit Pic <jsp:expression> name </jsp:expression></title>
        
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
                        <img src="profilepics/<jsp:expression>profile_pic</jsp:expression>" height="120px" style="border-radius: 20px; width: 100% ; margin-top: 40px; text-align: center;"/>
                    </div>
                    <div class="col-md-10">
                        <h2 style="font-family:Times New Roman, Times, serif;" >Edit Profile Picture </h2>
                        <form action="UpdateProfilePic" method="POST" enctype="multipart/form-data">
                            <h4><b><jsp:expression> name </jsp:expression></b> (<jsp:expression> session.getAttribute("session_email") </jsp:expression>)</h4><br><br>
                            <input type="file" name="Upload-Profile-Pic"><br><br>
                            <input type="submit" value="Update Profile Picture" class="btn btn-success">
                        </form>
                    </div>
                </div>
            </div>
            <div class="col-md-2" style="background-color:#A0AECD; margin-top:2px;"></div>
        </div>
        
        <jsp:include page="Footer.jsp"/>
        
    </body>
</html>

