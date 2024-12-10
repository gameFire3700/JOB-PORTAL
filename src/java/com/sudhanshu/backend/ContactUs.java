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

/**
 *
 * @author ASUS
 */
public class ContactUs extends HttpServlet
{
    @Override
    
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
       PrintWriter out=resp.getWriter();
        
       String name1=req.getParameter("name1");
       String email1=req.getParameter("email1");
       String subject1=req.getParameter("subject1");
       String message1=req.getParameter("message1");
       
        Date d=new Date();
        SimpleDateFormat sdf1=new SimpleDateFormat("dd:mm:yy");
        String date1=sdf1.format(d);
        
        SimpleDateFormat sdf2=new SimpleDateFormat("HH:MM:SS");
        String time1=sdf2.format(d);
        
        Connection con=null;
        try
        {
            con=DbConnection.getConnect();
            con.setAutoCommit(false);
            
            PreparedStatement ps=con.prepareStatement("insert into contact_us (name,email,subject,message,date1,time1) values(?,?,?,?,?,?)");
            ps.setString(1, name1);
            ps.setString(2, email1);
            ps.setString(3, subject1);
            ps.setString(4, message1);
            ps.setString(5, date1);
            ps.setString(6, time1);
            
          int i=ps.executeUpdate();
          if(i>0)
          {
               con.commit();
               
               String subject11="Thank you";
               String message11="Thank You For Contact us Our Team Will Back Some Time ";
               SendConfirmationMail.sendConfirmationMail(email1,subject11,message11);
               
               //req.setAttribute("Contct-us-message","Your mesage has received  ");
              // we have to refer this page and get the req.getattribute in success page page this is also a way
              
              
              RequestDispatcher rd1=req.getRequestDispatcher("Contact-Us-Successfully.jsp");
              rd1.include(req, resp);
             
              RequestDispatcher rd2=req.getRequestDispatcher("Contact-Us.jsp");
              rd2.include(req, resp);
          }
          else
          {
              //req.setAttribute("error-message","You Have Some error ");
              // we have to refer this page and get the getattribute in error page this is also a way
              
               RequestDispatcher rd1=req.getRequestDispatcher("Error.jsp");
              rd1.include(req, resp);
             
              RequestDispatcher rd2=req.getRequestDispatcher("Contact-Us.jsp");
              rd2.include(req, resp);
          }
           
        }
        catch(Exception e)
        {
         
          try
          {
            con.rollback();
            
             RequestDispatcher rd1=req.getRequestDispatcher("Error.jsp");
             rd1.include(req, resp);
             
             RequestDispatcher rd2=req.getRequestDispatcher("Contact-Us.jsp");
             rd2.include(req, resp);
          }
          catch(Exception ee)
          {
             out.print(e);
          }
          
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