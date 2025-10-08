<%-- 
    Document   : Profile
    Created on : 25-Apr-2024, 6:19:31 pm
    Author     : Sudhanshu
--%>

<%@page import="com.sudhanshu.backend.PathDetails"%>
<%@page import="java.io.File"%>
<%@page import="com.sudhanshu.connection.DbConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@page import="java.sql.Connection" %>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.ResultSet" %> 

<jsp:include page="CheckCookie"></jsp:include>


<jsp:scriptlet>
             String name=(String)session.getAttribute("session_name");
             String email=(String)session.getAttribute("session_email");
             String gender=(String)session.getAttribute("session_gender");
             String city=(String)session.getAttribute("session_city");
             String field=(String)session.getAttribute("session_field");
             String profile_pic=(String)session.getAttribute("session_profilepic");
             if(field==null || field.equals(""))
             {
                 field="---Not Available---";
             }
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
    
</jsp:scriptlet>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Welcome: <jsp:expression> name </jsp:expression></title>
        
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
                <div class="row job_Discription" style="border-radius: 20px;" >
                    <div class="col-md-2">
                        <a href="Edit-Profile-Pic.jsp"><img src="images/pencil.svg" style="float:right; height:15px;" /></a>
                        <img src="profilepics/<jsp:expression>profile_pic</jsp:expression>" height="120px" style="border-radius: 100px; width: 100%; margin-top: 30px; text-align: center;" />
                    </div>
                    <div class="col-md-8">
                        <h3 style="color: blue"> <jsp:expression> name.toUpperCase()  </jsp:expression> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            <input type="submit" value="Follow" class="btn btn-primary " style="width: 100px;border-radius: 10px;border: 1px solid gray;" /></h3>
                             
                        <b><jsp:expression> title </jsp:expression></b><br><br>
                        <span style="color: #666666"> Skills : </span><jsp:expression> skills </jsp:expression><br>
                        <span style="color: #666666"> Gender : </span> <jsp:expression> gender </jsp:expression><br>
                        <span style="color: #666666"> City:  </span>  <jsp:expression> city </jsp:expression><br>
                        <span style="color: #666666"> Field: </span>  <jsp:expression> field </jsp:expression><br>
                    </div>
                    <div class="col-md-2" >
                         <a href="Edit-Profile-About.jsp"><img src="images/pencil.svg" style="float: right; height:15px;" /></a>
                    </div>
                </div><br>
                    <div class="row job_Discription" style="border-radius: 20px;">
                       
                        <div class="col-md-12">
                            <h4 style="color: blue;">Education Details <a href="Add-Profile-Education.jsp">  <img src="images/plus-square.svg" style="float: right; height: 25px; "/> </a> </h4>
                              <jsp:scriptlet>
                                   String school="",degree="",grade="",year="", id="",description="";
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
                                            degree=rs.getString("degree");
                                            grade=rs.getString("grade");
                                            year=rs.getString("year");
                                            description=rs.getString("description");
                             </jsp:scriptlet>
                                            
                            <div class="row" style="background-color: #ccffcc">
                                <div class="col-md-2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <img src="images/education.svg" height="50px"> </div>
                                <div class="col-md-10">
                                    <a href="Edit-Profile-Education.jsp?id=<jsp:expression>id</jsp:expression>"> <img src="images/pencil2.svg" style="float: right; height:15px;" /></a>
                                <b><img src="images/collage.png" height="20px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<jsp:expression> school </jsp:expression></b><br>
                                <img src="images/degree-scroll.svg" height="20px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<jsp:expression> degree </jsp:expression><span style="color: #999999">(<jsp:expression> year </jsp:expression>)</span><br>
                                <img src="images/grade.png" height="20px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<jsp:expression> grade </jsp:expression>%<br>
                                
                                </div>
                            </div><br>
                            
                            <jsp:scriptlet>
                                        }
                                   }
                                   catch(Exception e)
                                   {
                                       out.print(e);
                                    }
                                 finally
                                    {
                                         Connection con = null;
                                         try
                                         {
                                             con.close();
                                         }
                                        catch(Exception ee)
                                        {
                                              ee.printStackTrace();
                                        }
                                    }
                               </jsp:scriptlet>
                        </div>
                    </div><br>
                    
                    <div class="row job_Discription" style="border-radius: 20px;" >
                         <div class="col-md-12">
                            <h4 style="color: blue;">Experience Details <a href="Add-Profile-Experience.jsp">  <img src="images/plus-square.svg" style="float: right; height: 25px; "/> </a> </h4>
                              <jsp:scriptlet>
                                   String company1="",location1="",year1="", jobtitle1="", id1="",description1="";
                                   
                                   
                                   try
                                   {
                                       
                                        Connection con=DbConnection.getConnect();
            
                                        PreparedStatement ps=con.prepareStatement("select * from experience_details where email=?");
                                        ps.setString(1, email);
                                        
                                        ResultSet rs=ps.executeQuery();
                                        while(rs.next())
                                        {
                                            id1=rs.getString("id");
                                            company1=rs.getString("company");
                                            location1=rs.getString("location");
                                            year1=rs.getString("year");
                                            jobtitle1=rs.getString("job_title");
                                            description1=rs.getString("description");
                                            
                             </jsp:scriptlet>
                                            
                            <div class="row" style="background-color: #ccffcc">
                                <div class="col-md-2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <img src="images/experience.png" height="50px"> </div>
                                <div class="col-md-10">
                                    <a href="Edit-Profile-Experience.jsp?id=<jsp:expression>id1</jsp:expression>"> <img src="images/pencil2.svg" style="float: right; height:15px;" /></a>
                                <b><img src="images/office-building.png" height="20px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<jsp:expression> company1 </jsp:expression></b><br>
                                <img src="images/google-maps.png" height="20px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<jsp:expression> location1 </jsp:expression><span style="color: #999999">(<jsp:expression> year1 </jsp:expression>)</span><br>
                                <img src="images/JobTitle.png" height="20px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<jsp:expression> jobtitle1 </jsp:expression><br>
                                
                                </div>
                            </div><br>
                            
                            <jsp:scriptlet>
                                        }
                                   }
                                   catch(Exception e)
                                   {
                                       out.print(e);
                                    }
                                    finally
                                    {
                                         Connection con=null;
                                         try
                                         {
                                             con.close();
                                         }
                                        catch(Exception ee)
                                        {
                                              ee.printStackTrace();
                                        }

                                    }
                                 </jsp:scriptlet> 
                        </div>
                    </div><br><br>
                  
                    <div class="row job_Discription" style="border-radius: 10px;font-family:Times New Roman, Times, serif;">
                       
                        <div class="col-md-12">
                            <h4 style="color: blue;">Resume Details </h4>
                        <div class="row" >
                            <div class="col-md-12" style="background-color: #ccffcc">
                                <a href="UploadResume.jsp" style="text-decoration: none; font-size: 20px; font-weight: bold;color: #0033cc"><img src="images/plus-square.svg" style="height:25px;" /> &nbsp;&nbsp;&nbsp; Upload Resume </a>
                            <jsp:scriptlet>
                                String file_name=null;
                                try
                                {
                                      Connection con=DbConnection.getConnect();
                                      PreparedStatement ps=con.prepareStatement("select * from resumes where email=?");
                                      ps.setString(1, email);
                                        
                                     ResultSet rs=ps.executeQuery();
                                     if(rs.next())
                                     {
                                        file_name=rs.getString("path");

                                     </jsp:scriptlet>
                                
                                &nbsp;&nbsp;&nbsp;<a href="DownloadResume?fn=<jsp:expression> file_name </jsp:expression>" class="btn btn-primary" style="border-radius: 20px;" >Download Resume</a>
                                
                            <jsp:scriptlet>
                                     }
                                }
                                catch(Exception e)
                                {
                                    e.printStackTrace();
                                }
                            </jsp:scriptlet>   
                            </div>
                        </div><br>
                        <div class="row">
                            <div class="col-md-12" style="background-color: #ccffcc">
                                <a href="Resume-Builder-Details.jsp" style="text-decoration: none; font-size: 20px; font-weight: bold; color: #0033cc;"> <img src="images/pencil.svg" style=" height: 20px; "/> &nbsp;&nbsp;&nbsp; Build My Resume </a>
                            <jsp:scriptlet>
                                
                                   File f=new File(PathDetails.RESUME_BUILDER_PATH+email+".pdf");
                                   if(f.exists())
                                   {
                               
                            </jsp:scriptlet>
                                
                                &nbsp;&nbsp;&nbsp;<a href="DownloadResumeBuilder?fn=<jsp:expression> email+".pdf" </jsp:expression>" class="btn btn-primary " style="border-radius: 20px;" >Download Resume</a>
                            
                            <jsp:scriptlet>
                            } 
                            </jsp:scriptlet>
                            </div>
                        </div>
                        </div>  
                    </div><br><br>
                    
            </div>
            <div class="col-md-2" style="background-color:#A0AECD; margin-top:2px;"></div>
        </div>
        
        <jsp:include page="Footer.jsp"/>
        
    </body>
</html>
