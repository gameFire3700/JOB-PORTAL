<%-- 
    Document   : Header
    Created on : 22-Apr-2024, 11:36:33 am
    Author     : Sudhanshu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Header Page</title>
        
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" >
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" ></script>
        
        <link rel="stylesheet" type="text/css" href="css/style.css" />
    </head>
    <body>
         <div class="row header_bg ">
                    <div class="col-md-9">
                        <a href="index.jsp" style="text-decoration: none;">
                            <img src="images/naukri4U.jpg" height="50" style= "border-radius: 20px;"/>
                            <span class="logo_text_design">Job Portal</span>
                        </a>
                    </div>
                    <div class="col-md-3" style="font-size:20px;">
                        <span style="float: right"><a href="Login.jsp" class="hyperlink_design"><input type="button" value="Login" class="btn btn-primary " style="background-color: green; border-radius: 20px; font-size: 18px; "/></a> <a href="Register.jsp" class="hyperlink_design"><input type="button" value="Register" class="btn btn-primary " style="background-color: orange;border-radius: 20px; font-size: 18px;"/> </a></span>
                    </div>
          </div>
    </body>
</html>
