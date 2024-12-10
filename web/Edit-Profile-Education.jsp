<%-- 
    Document   : Edit-Profile-Education
    Created on : 06-May-2024, 8:31:03 pm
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
    String school="",degree="",year="",grade="",description="";
</jsp:declaration>

<jsp:scriptlet>
             String name=(String)session.getAttribute("session_name");
            
             String id=request.getParameter("id");
             
             try
             {
                 
                 Connection con=DbConnection.getConnect();
            
                 PreparedStatement ps=con.prepareStatement("select * from education_detials where id=?");
                 ps.setString(1, id);
                
                 ResultSet rs=ps.executeQuery();
                 while(rs.next())
                 {
                       school=rs.getString("school");
                       degree=rs.getString("degree");
                       year=rs.getString("year");
                       grade=rs.getString("grade");
                       description=rs.getString("description");
                       
                 }
             }
             catch(Exception e)
             {
                  out.print(e);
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
            function submitFunction(val)
            {
                if(val==='update')
                {
                    document.editeduform.action="EditEducationDetails";
                    document.editeduform.submit();
                }
                if(val==='delete')
                {
                    document.editeduform.action="DeleteEducationDetails";
                    document.editeduform.submit();
                }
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
                        <h2 style="font-family:Times New Roman, Times, serif;" > Edit Educational Details </h2>
                        <h4><b><jsp:expression> name </jsp:expression></b>  (<jsp:expression> session.getAttribute("session_email") </jsp:expression>)</h4><br><br>
                        <form name="editeduform" method="POST" >
                            <input type="hidden" value="<jsp:expression> id </jsp:expression>" name="id1">
                            School/College: <br>  <input type="text" placeholder="IIT Kanpur" name="school1" class="textfeild_Design" value="<jsp:expression> school </jsp:expression>" /><br><br>
                            Degree: <br> <input type="text" placeholder="Eg. B.tech OR Other" name="degree1" class="textfeild_Design" value="<jsp:expression> degree </jsp:expression>"/><br><br>
                            Year : <br> <input type="text" placeholder="Eg. 2021-2025" name="year1" class="textfeild_Design" value="<jsp:expression> year </jsp:expression>" /><br><br>
                            Grade : <br> <input type="text" placeholder="Eg.90" name="grade1"  class="textfeild_Design" value="<jsp:expression> grade </jsp:expression>" /> % <br><br>
                            Description/Hobby: <br><textarea placeholder="Activities and Hobby" name="description1" class="textarea_Design"><jsp:expression> description </jsp:expression></textarea><br><br>
                            <input type="submit" value="Update Education Details" class="btn btn-danger" onclick="submitFunction('update')" /> &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                            <input type="submit" value="Delete Education Details" class="btn btn-danger" onclick="submitFunction('delete')"/>
                        </form>
                    </div>
                </div>
            </div>
            <div class="col-md-2" style="background-color:#A0AECD; margin-top:2px;"></div>
        </div>
        
        <jsp:include page="Footer.jsp"/>
        
    </body>
</html>
