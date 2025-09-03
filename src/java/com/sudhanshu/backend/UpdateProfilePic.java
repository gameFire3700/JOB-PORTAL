/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sudhanshu.backend;

import com.sudhanshu.connection.DbConnection;
import java.io.IOException;
import java.util.List;
import java.io.File;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

/**
 *
 * @author ASUS
 */
public class UpdateProfilePic extends HttpServlet
{
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        HttpSession session=req.getSession();
        String email=(String)session.getAttribute("session_email");
        
        String file_name = null;
        try
        {
              DiskFileItemFactory factory=new DiskFileItemFactory();
              ServletFileUpload sfu=new ServletFileUpload(factory);
              List<FileItem> items=sfu.parseRequest(req);
              FileItem item=items.get(0);
              String file_path=item.getName();
              File file=new File(file_path);
              file_name=file.getName();  
              
              File f1=new File(PathDetails.POFILE_PIC_PATH+file_name);
              item.write(f1);
        }
        catch(Exception e)
        {
          e.printStackTrace();
        }
        
        Connection con=null; 
        try 
        {
              con=DbConnection.getConnect();
              con.setAutoCommit(false);
            
              PreparedStatement ps=con.prepareStatement("update profile_pics set path=? where email=?");
              ps.setString(1, file_name);
              ps.setString(2, email);
              
              int i = ps.executeUpdate();
              if(i>0)
              {
                    session.setAttribute("session_profilepic", file_name); 
                    con.commit();
                    resp.sendRedirect("Edit-Profile-Pic.jsp");
              }
              else
              {
                   con.rollback();
                   RequestDispatcher rd1=req.getRequestDispatcher("Error.jsp");
                   rd1.include(req, resp);
                   
                   RequestDispatcher rd2=req.getRequestDispatcher("Edit-Profile-Pic.jsp");
                   rd2.include(req, resp);
              }
        } 
        catch (Exception e)
        {
            try
            {   
                  con.rollback();
            }
            catch(Exception ee)
            {
                ee.printStackTrace();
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
              e.printStackTrace();
           }
        }
      }
    }
