/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sudhanshu.backend;

import com.sudhanshu.connection.DbConnection;
import java.io.IOException;
import javax.servlet.ServletException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.RequestDispatcher;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author ASUS
 */
public class JobSearchByTechnology extends HttpServlet
{
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
    {
        PrintWriter out=resp.getWriter();
        
        String tech1=req.getParameter("technology");
        
        String jobid=null,job_profile,company,experience,description,date1,time1;
        Connection con=null;
        try
        {
            con=DbConnection.getConnect();
            PreparedStatement ps=con.prepareStatement("select * from jobs where  job_profile LIKE '%"+tech1+"%'");
            //ps.setString(1, tech1);
            ResultSet rs=ps.executeQuery();
            while(rs.next())
            {
               jobid=rs.getString("id");
               job_profile=rs.getString("job_profile");
               company=rs.getString("company");
               experience=rs.getString("experience");
               description=rs.getString("description");
               date1=rs.getString("date1");
               time1=rs.getString("time1");
               
               out.print("<div class=\"col-md-12 job_Discription\" style=\"border-radius: 20px;\">\n" +
"                            <span style=\"font-size: 25px;\"><b>  "+job_profile+"  </b></span><br>\n" +
"                        <img src=\"images/office-building.png\" height=\"20px\"/> <b><span style=\"color: #3333ff\"> Company : </span></b> <span>  "+company+"  </span><br>\n" +
"                        <img src=\"images/experience.png\" height=\"21px\"/> <b><span style=\"color: #3333ff\"> Experience :</span> </b><span>  "+experience+"  </span><br>\n" +
"                        <img src=\"images/job-description.png\" height=\"21px\">  <b> <span style=\"color: #3333ff\"> Job-Description : </span></b><span>  "+description+" </span><br>\n" +
"                        <img src=\"images/calendar.png\" height=\"21px\"><b> <span style=\"color: #3333ff\"> Date Of Posting : </span></b><span>  "+date1+" </span><br><br>\n" +
"                        \n" +
"                        <a href=\"Job-Description.jsp?jobid= "+jobid+" \" > See Full Details </a><br>\n" +
"                        </div>");
               
            }
        }
        catch(Exception e)
        {
           out.print(e);
        }
        finally
        {
          try
          {
              con.close();
          }
          catch(Exception e)
          {
            e.printStackTrace();
          }
        }
        
    }
}
