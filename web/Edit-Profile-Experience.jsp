<%-- 
    Document   : Edit-Profile-Experience
    Created on : 11-May-2024, 11:40:53 am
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
    String company="",location="",year="",job_title="",description="",id="";
</jsp:declaration>

<jsp:scriptlet>
             String name=(String)session.getAttribute("session_name");
            
             id=request.getParameter("id");
             
             try
             {
                 Connection con=DbConnection.getConnect();
                 
                 PreparedStatement ps=con.prepareStatement("select * from experience_details where id=?");
                 ps.setString(1, id);
                
                 ResultSet rs=ps.executeQuery();
                 while(rs.next())
                 {
                       company=rs.getString("company");
                       location=rs.getString("location");
                       year=rs.getString("year");
                       job_title=rs.getString("job_title");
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
                    document.editexpform.action="EditExperienceDetails";
                    document.editexpform.submit();
                }
                if(val==='delete')
                {
                    document.editexpform.action="DeleteExperienceDetails";
                    document.editexpform.submit();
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
                        <h2 style="font-family:Times New Roman, Times, serif;" > Edit Experience Details </h2>
                        <h4><b><jsp:expression> name </jsp:expression></b>  (<jsp:expression> session.getAttribute("session_email") </jsp:expression>)</h4><br><br>
                        <form name="editexpform" method="POST" >
                            <input type="hidden" value="<jsp:expression> id </jsp:expression>" name="id1">
                            Company: <br>  <input type="text" placeholder="Eg. Infosis" name="company1" class="textfeild_Design" value="<jsp:expression> company </jsp:expression>" /><br><br>
                            Location: <br> <input type="text" placeholder="Eg. Mumbail" name="location1" class="textfeild_Design" value="<jsp:expression> location </jsp:expression>"/><br><br>
                            Year : <br> <input type="text" placeholder="Eg. 2021-2025" name="year1" class="textfeild_Design" value="<jsp:expression> year </jsp:expression>" /><br><br>
                            Title : <br> <input type="text" placeholder="Eg.JR. Java Developer" name="jobtitle1"  class="textfeild_Design" value="<jsp:expression> job_title </jsp:expression>" /><br><br>
                            Description: <br><textarea placeholder="Activities and Achivement" name="description1" class="textarea_Design"><jsp:expression> description </jsp:expression></textarea><br><br>
                            <input type="submit" value="Update Experience Details" class="btn btn-danger" onclick="submitFunction('update')"/>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                            <input type="submit" value="Delete Experience Details" class="btn btn-danger" onclick="submitFunction('delete')"/>
                        </form>
                    </div>
                </div>
            </div>
            <div class="col-md-2" style="background-color:#A0AECD; margin-top:2px;"></div>
        </div>
        
        <jsp:include page="Footer.jsp"/>
        
    </body>
</html>
