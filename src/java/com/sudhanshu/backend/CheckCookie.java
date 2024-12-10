/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sudhanshu.backend;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ASUS
 */
public class CheckCookie extends HttpServlet
{
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        HttpSession session=req.getSession();
        
                
        String email=(String)session.getAttribute("session_email");
        
        if(email==null ? email==null : email.trim().equals("null"))
        {
            Cookie[] ck=req.getCookies();
           if(ck != null)
          {
           for(Cookie cookie : ck)
           {
               if(cookie.getName().equals("cookie_email"))
               {
                   email=cookie.getValue();
                   
                   req.setAttribute("email1", email);
                   
                   RequestDispatcher rd1=req.getRequestDispatcher("GetUserData");
                   rd1.include(req, resp);
               }
           }
        }
        else
        {
           resp.sendRedirect("index.jsp");
        }
          
        }
        
        
    }
}
