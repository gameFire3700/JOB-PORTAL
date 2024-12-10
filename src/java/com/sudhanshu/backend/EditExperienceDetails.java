/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sudhanshu.backend;

import com.sudhanshu.connection.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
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
public class EditExperienceDetails extends HttpServlet
{

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
    {
        
        PrintWriter out=resp.getWriter();
       
        String id2=req.getParameter("id1");
        String company2=req.getParameter("company1");
        String location2=req.getParameter("location1");
        String year2=req.getParameter("year1");
        String jobtitle2=req.getParameter("jobtitle1");
        String description2=req.getParameter("description1");
        
        Connection con=null;
        PreparedStatement ps=null;
        try 
        {
           con=DbConnection.getConnect(); 
           con.setAutoCommit(false);
            
           ps=con.prepareStatement("update experience_details set company=?,location=?,year=?,job_title=?,description=? where id=?");
           
           ps.setString(1, company2);
           ps.setString(2, location2);
           ps.setString(3, year2);
           ps.setString(4, jobtitle2);
           ps.setString(5, description2);
           ps.setString(6, id2);
           
           int i=ps.executeUpdate();
           if(i>0)
           {
               con.commit();
               resp.sendRedirect("Profile.jsp");
           }
           else
           {
                con.rollback();
                RequestDispatcher rd1=req.getRequestDispatcher("Error.jsp");
                rd1.include(req, resp);
           
                RequestDispatcher rd2=req.getRequestDispatcher("Edit-Profile-Experience.jsp");
                rd2.include(req, resp);
           }
        } 
        catch (Exception e)
        {
           try
            {
               con.rollback();
            } 
            catch (Exception ee)
            {
                ee.printStackTrace();
            }
        }
        finally
        {
              try
              {
                 ps.close();
                 con.close();
              }
              catch(Exception ee)
              {
                  ee.printStackTrace();
              }
        }
       
    }
    
}
