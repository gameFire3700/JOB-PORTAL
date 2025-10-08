<%-- 
    Document   : Register
    Created on : 23-Apr-2024, 5:15:22 pm
    Author     : Sudhanshu
--%>

    
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register Page</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" >
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" ></script>
        
        <link rel="stylesheet" type="text/css" href="css/style.css" />
        
        <script>
            
            function val(v)
            {
                document.getElementById(v).innerHTML="";
            }
            
            function validation()
            {
               var flag=true; 
               var name2=document.regform.name1.value;
               var email2=document.regform.email1.value;
               var pass2=document.regform.pass1.value;
               var gender2=document.regform.gender1.value;
              // var fields2=document.regform.field1.value;
               var city2=document.regform.city1.value;
               
               var name_pattern = /^[a-zA-Z ]{5,30}$/;
               var email_pattern = /^([a-zA-Z0-9])(([a-zA-Z0-9])*([\._\+-])*([a-zA-Z0-9]))*@(([a-zA-Z0-9\-])+(\.))+([a-zA-Z]{2,4})+$/;
               var password_pattern = /^(?=.*[0-9])(?=.*[!@#$%^&*])[a-zA-Z0-9!@#$%^&*]{6,16}$/;

               
               /*
                if we dont use the regex pattern then we can use the seperate if else
                
                if(pass2.length<6) && pass2.length>16
               {
                  
               }
                if(pass2.search(/[a-zA-Z]/) < 0)
                 {
                 
                 
                 }
                if(pass2.search(/[0-9]/) < 0)
                 {
                 
                 
                 }
                 if(pass2.search(/[@_]/) < 0)
                 {
                 
                 
                 }
                */
               
               if(!name2.match(name_pattern))
               {
                   document.getElementById('name_error').innerHTML="Name is not Properly Formatted (Name Will be 5-30 character)";
                   flag=false;
               }
               if(name2==="")
               {
                  document.getElementById('name_error').innerHTML="Name Cannot Be Empty";
                  flag=false;
               }
               
               if(!email2.match(email_pattern))
               {
                  document.getElementById('email_error').innerHTML="Email is not Properly Formated";
                  flag=false; 
               }   
               if(email2==="")
               {
                    document.getElementById('email_error').innerHTML="Email Cannot Be Empty";
                    flag=false;
               } 
               
               if(!pass2.match(password_pattern))
               {
                   document.getElementById('password_error').innerHTML="Password is not properly Formated(Password should Contins Special Character,Integer,Alphabet) ";
                   flag=false;
               }   
               if(pass2==="")
               {
                    document.getElementById('password_error').innerHTML="Password Cannot Be Empty";
                    flag=false;
               }
               
               
               if(gender2==="")
               {
                   document.getElementById('gender_error').innerHTML="Please Select The Gender";
                   flag=false;
               } 
              /* else if(fields2==="")
               {
                   alert("Please Select the one fields");
                   return false;
               } */
               if(city2==="Select City")
               {
                   document.getElementById('city_error').innerHTML="Select At Least One City";
                   flag=false;
               } 
               return flag;
               
            }    
              /* if(name2==="")
               {
                   alert("Name cannot be empty");
                   return false;
               }   
               else if(email2==="")
               {
                   alert("Email cannot be empty");
                   return false;
               } 
               else if(pass2==="")
               {
                   alert("Password cannot be empty");
                   return false;
               } 
               else if(gender2==="")
               {
                   alert("Please select gender");
                   return false;
               } 
               else if(fields2==="")
               {
                   alert("Please Select the one fields");
                   return false;
               } 
               else if(city2==="Select City")
               {
                   alert("Please Select the city ");
                   return false;
               } 
               else
               {
                   document.regform.action="reg";
                   document.regform.submit();
               } */
               
            
        </script>
        
    <body>
        <div class="container-fluid">
            <jsp:include page="Header.jsp"/>
            <jsp:include page="Menubar.jsp"/> 

            <div class="row">
                <div class="col-md-3" style="background-color: #A0AECD;">

                </div>
                <div class="col-md-6 reg_dev_design">
                    <form method="POST" name="regform" onsubmit="return validation()" action="reg">
                        <br><h1>Create Your Profile</h1><br>
                         
                        
                        <label>Enter Name :</label><br>
                        <input type="text" placeholder="Enter Name" name="name1" class="reg_testfeild_design" onkeyup="val('name_error')"/> <br> <span id="name_error" style="color: red"></span> <br><br>
                        <label>Enter Email :</label><br>
                        <input type="text" placeholder="Enter Email" name="email1" class="reg_testfeild_design" onkeyup="val('email_error')" /> <br> <span id="email_error" style="color: red"></span> <br><br>
                        <label>Enter Password :</label><br>
                        <input type="password" placeholder="Enter Password" name="pass1" class="reg_testfeild_design"  onkeyup="val('password_error')" /> <br> <span id="password_error" style="color: red"></span> <br><br>
                        <b> Select Gender: </b> <input type="radio" name="gender1" value="Male" /> Male <input type="radio" name="gender1" value="Female" /> Female <br> <span id="gender_error" style="color: red"></span> <br><br>
                        <b> Select Fields : </b> <input type="checkbox" name="field1" value="Information Technology" />Information Technology
                        <input type="checkbox" name="field1" value="Computer Science" />Computer Science<br>
                        <input type="checkbox" name="field1" value="Marketing" />Marketing
                        <input type="checkbox" name="field1" value="Data Science" />Data Science<br><br>
                        <select name="city1" class="reg_testfeild_design"> 
                            <option>Select City</option>
                            <option value="Indore">Indore</option>
                            <option value="Hyderabad">Hyderabad</option>
                            <option value="Gurugram">Delhi</option>
                            <option value="Mumbai">Mumbai</option>
                            <option value="Delhi">Delhi</option>
                        </select> <br> <span id="city_error" style="color: red"></span>  <br><br>
                        <input type="submit" value="Register" class="btn btn-primary"/><br><br>

                        </div>
                        <div class="col-md-3" style="background-color: #A0AECD;">

                        </div>
                </div>

                </form>
                <jsp:include page="Footer.jsp"/> 
            </div>
    </body>
</html>
