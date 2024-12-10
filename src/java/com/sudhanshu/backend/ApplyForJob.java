/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sudhanshu.backend;

import com.sudhanshu.connection.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ASUS
 */
public class ApplyForJob extends HttpServlet
{
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
    {
        PrintWriter out=resp.getWriter();
        
        HttpSession session=req.getSession();
        String email=(String) session.getAttribute("session_email");
        
        String jobid=req.getParameter("job_id");
        
        Date d=new Date();
        SimpleDateFormat sdf1=new SimpleDateFormat("dd-MM-yyyy");
        String date1=sdf1.format(d);
        SimpleDateFormat sdf2=new SimpleDateFormat("HH:mm:ss");
        String time1=sdf2.format(d);
        
       Connection con=null;
       try
       {
           con=DbConnection.getConnect();
           con.setAutoCommit(false);
            
           PreparedStatement ps=con.prepareStatement("insert into applied_jobs(email,job_id,date1,time1) values(?,?,?,?)");
           ps.setString(1, email);
           ps.setString(2, jobid);
           ps.setString(3, date1);
           ps.setString(4, time1);
           int i=ps.executeUpdate();
           if(i>0)
           {
              con.commit();
              
               RequestDispatcher rd1=req.getRequestDispatcher("JobSuccessApplied.jsp");
               rd1.include(req, resp);
               RequestDispatcher rd2=req.getRequestDispatcher("Job-Description.jsp?jobid="+jobid);
               rd2.include(req, resp);
           }
           else
           {
               con.rollback();
               RequestDispatcher rd3=req.getRequestDispatcher("Error.jsp");
               rd3.include(req, resp);
               RequestDispatcher rd4=req.getRequestDispatcher("Job-Description.jsp?jobid="+jobid);
               rd4.include(req, resp);
           }
        }
        catch(Exception e)
       {
           try
           {
              con.rollback();
           }
           catch(Exception ee)
           {
              out.print(ee);
           }
               RequestDispatcher rd1=req.getRequestDispatcher("Error.jsp");
               rd1.include(req, resp);
               RequestDispatcher rd2=req.getRequestDispatcher("Job-Description.jsp?jobid="+jobid);
               rd2.include(req, resp);
             
       }
       finally
       {
         try
         {
           con.close();
         }
         catch(Exception e)
         {
           out.print(e);
         }
       }
    }
}
