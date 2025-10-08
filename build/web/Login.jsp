<%-- 
    Document   : Login
    Created on : 23-Apr-2024, 5:10:00 pm
    Author     : Sudhanshu
--%>
<jsp:include page="CheckCookie"></jsp:include>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Page</title>
       
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" >
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" ></script>
        
        <link rel="stylesheet" type="text/css" href="css/style.css" />
    </head>
    <body>
       <div class="container-fluid">
            <jsp:include page="Header.jsp"/>
            <jsp:include page="Menubar.jsp"/> 

            <jsp:include page="LoginDiv.jsp"/>
            <jsp:include page="Footer.jsp"/> 
            </div>
    </body>
</html>
  