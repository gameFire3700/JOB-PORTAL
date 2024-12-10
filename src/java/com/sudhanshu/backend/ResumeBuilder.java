/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sudhanshu.backend;

import com.itextpdf.text.BaseColor;
import java.awt.Font;
import com.itextpdf.text.Document;
import com.itextpdf.text.FontFactory;
import com.itextpdf.text.Image;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.Phrase;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;
import com.sudhanshu.connection.DbConnection;
import java.io.FileOutputStream;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author ASUS
 */
public class ResumeBuilder extends HttpServlet
{
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
    {
        try
        {
              //====================================
                 HttpSession session=req.getSession();
                 String name2=(String)session.getAttribute("session_name");
                 String email2=(String)session.getAttribute("session_email");
                 String profilePic=(String)session.getAttribute("session_profilepic");
             //======================================
        
        String address2=req.getParameter("address1");
        String career2=req.getParameter("career1");
        String hobbies2=req.getParameter("hobbies1");
        String dob2=req.getParameter("dob1");
        String gender2=req.getParameter("gender1");
        String language2=req.getParameter("language1");
        
        //1. create pdf file_name
        String resume_pdf_name=email2 +".pdf";
        //2. create Document class object
        Document document=new Document();
        //3. create PdfWriter instance
        PdfWriter writer=PdfWriter.getInstance(document,  new FileOutputStream(PathDetails.RESUME_BUILDER_PATH+resume_pdf_name));
        //4. open Document
        document.open();
          
            // ================== title=================
            String font_name="Times";
            float font_size=30;
            int style=Font.BOLD;
            Paragraph title=new Paragraph("Resume",FontFactory.getFont(font_name, font_size, style, BaseColor.BLUE));
            document.add(title);
            //--------------------------------------
            
            Paragraph emptyspace=new Paragraph(" ");
            document.add(emptyspace);
            
            //--------------------image, name and Email---------------
            
            Image image1=Image.getInstance(PathDetails.POFILE_PIC_PATH+profilePic);
            image1.scaleAbsolute(100f, 100f);
            document.add(image1);
            
            float name_font_size=20;
            Paragraph name=new Paragraph(name2,FontFactory.getFont(font_name, name_font_size, style, BaseColor.BLACK));
            document.add(name);
            
            float email_font_size=15;
            Paragraph email=new Paragraph(("("+email2+")"),FontFactory.getFont(font_name, email_font_size, style, BaseColor.BLACK));
            document.add(email);
        
            //-----------------------------------
            
            document.add(emptyspace);
            
            // -----------------------career Objective---------------
            
            float co_font_size=20;
            int co_style=Font.BOLD;
            Paragraph careerTitle=new Paragraph("Career Objective",FontFactory.getFont(font_name, co_font_size, co_style, BaseColor.BLUE));
            document.add(careerTitle);
            
            float career_font_size=15;
            int career_style=Font.PLAIN;
            Paragraph career=new Paragraph(career2 , FontFactory.getFont(font_name, career_font_size, career_style, BaseColor.BLACK));
            document.add(career);
            
            //-----------------------------------
            
            document.add(emptyspace);
            
            //----------------------Educational Details ----------------
            
            float edu_font_size=20;
            int edu_style=Font.BOLD;
            Paragraph EducationTitle=new Paragraph("Educational Qualification",FontFactory.getFont(font_name, edu_font_size, edu_style, BaseColor.BLUE));
            document.add(EducationTitle);
            
            PdfPTable table=new PdfPTable(4);
            
            table.setSpacingBefore(20);
            
            PdfPCell c1=new PdfPCell(new Phrase("Year"));
            table.addCell(c1);
            
            PdfPCell c2=new PdfPCell(new Phrase("School/College"));
            table.addCell(c2);
            
            PdfPCell c3=new PdfPCell(new Phrase("Degree"));
            table.addCell(c3);
            
            PdfPCell c4=new PdfPCell(new Phrase("Grade"));
            table.addCell(c4);
            
            String school1="",year1="",degree1="",grade1="";
            Connection con = null;
            try
            {
                 con=DbConnection.getConnect();
                 PreparedStatement ps=con.prepareStatement("select * from education_detials where email=?");
                 ps.setString(1, email2);
                 
                 ResultSet rs=ps.executeQuery();
                 while(rs.next())
                 {
                      year1=rs.getString("year");
                      school1=rs.getString("school");
                      degree1=rs.getString("degree");
                      grade1=rs.getString("grade");
                      
                      table.addCell(year1);
                      table.addCell(school1);
                      table.addCell(degree1);
                      table.addCell(grade1);
                 }
                 
            }
            catch(Exception e)
            {
              e.printStackTrace();
            }
            finally
            {
              try
              {
                   con.close();
              }
              catch(Exception ee)
              {
                 ee.printStackTrace();
              }
                      
            }
            
            document.add(table);
            //-------------------------------------------
            
            document.add(emptyspace);
            
            //----------------------Experience Details ----------------
            
            float exp_font_size=20;
            int exp_style=Font.BOLD;
            Paragraph ExperienceTitle=new Paragraph("Experience Details",FontFactory.getFont(font_name, exp_font_size, exp_style, BaseColor.BLUE));
            document.add(ExperienceTitle);
            
            PdfPTable table2=new PdfPTable(4);
            
            table2.setSpacingBefore(20);
            
            PdfPCell ex1=new PdfPCell(new Phrase("Company"));
            table2.addCell(ex1);
            
            PdfPCell ex2=new PdfPCell(new Phrase("Location"));
            table2.addCell(ex2);
            
            PdfPCell ex3=new PdfPCell(new Phrase("Year"));
            table2.addCell(ex3);
            
            PdfPCell ex4=new PdfPCell(new Phrase("Job-Title"));
            table2.addCell(ex4);
            
            String company1="",expyear1="",location1="",job_title1="";
            Connection con2 = null;
            try
            {
                 con2=DbConnection.getConnect();
                 PreparedStatement ps2=con2.prepareStatement("select * from experience_details where email=?");
                 ps2.setString(1, email2);
                 
                 ResultSet rs2=ps2.executeQuery();
                 while(rs2.next())
                 {
                      expyear1=rs2.getString("year");
                      company1=rs2.getString("company");
                      location1=rs2.getString("location");
                      job_title1=rs2.getString("job_title");
                      
                      table2.addCell(expyear1);
                      table2.addCell(company1);
                      table2.addCell(location1);
                      table2.addCell(job_title1);
                 }
                 
            }
            catch(Exception e)
            {
              e.printStackTrace();
            }
            finally
            {
              try
              {
                   con2.close();
              }
              catch(Exception ee)
              {
                 ee.printStackTrace();
              }
                      
            }
            
            document.add(table2);
            //===========================
            
            document.add(emptyspace);
            
            //-----------------------Hobbie -------------
            float Hobby_font_size=20;
            int Hobby_style=Font.BOLD;
            Paragraph Hobbies=new Paragraph("Hobbies",FontFactory.getFont(font_name, Hobby_font_size, Hobby_style, BaseColor.BLUE));
            document.add(Hobbies);
            
            float Hobby2_font_size=15;
            int Hobby2_style=Font.PLAIN;
            Paragraph Hobbies2=new Paragraph(hobbies2,FontFactory.getFont(font_name, Hobby2_font_size, Hobby2_style, BaseColor.BLACK));
            document.add(Hobbies2);
            
            //-------------------------------------------
            
            document.add(emptyspace);
            
            //-----------------------Personal Details -------------
            
            Paragraph PersonalDetials=new Paragraph("Personal Information",FontFactory.getFont(font_name, Hobby_font_size, Hobby_style, BaseColor.BLUE));
            document.add(PersonalDetials);
            
            
            Paragraph dob=new Paragraph("Date Of Birth : "+dob2,FontFactory.getFont(font_name, Hobby2_font_size, Hobby2_style, BaseColor.BLACK));
            document.add(dob);
            
            Paragraph GenderMaritial=new Paragraph("Gender and Maritial Status : "+gender2,FontFactory.getFont(font_name, Hobby2_font_size, Hobby2_style, BaseColor.BLACK));
            document.add(GenderMaritial);
            
            Paragraph LanguageProficiency=new Paragraph("Language Proficiency : "+language2,FontFactory.getFont(font_name, Hobby2_font_size, Hobby2_style, BaseColor.BLACK));
            document.add(LanguageProficiency);
            
            Paragraph Address2 =new Paragraph("Address : "+address2,FontFactory.getFont(font_name, Hobby2_font_size, Hobby2_style, BaseColor.BLACK));
            document.add(Address2);
            
            //---------------------------------------
             document.add(emptyspace);
            
            //-----------------------Declaration Details -------------
            
            Paragraph Declaration=new Paragraph("DECLARATION",FontFactory.getFont(font_name, Hobby_font_size, Hobby_style, BaseColor.BLUE));
            document.add(Declaration);
            
            
            Paragraph mydec1=new Paragraph(name2+"hereby declare that all information provided in this resume is true and complete to the best of my knowledge. I understand that any false information or omissions may lead to rejection of my application or termination of employment if discovered at a later date.",FontFactory.getFont(font_name, Hobby2_font_size, Hobby2_style, BaseColor.BLACK));
            document.add(mydec1);
            
            //-----------------------------------------
            document.add(emptyspace);
            
            //-----------------------last Details -------------
            
            Paragraph lname=new Paragraph( "Name : "+name2,FontFactory.getFont(font_name, Hobby2_font_size, Hobby2_style, BaseColor.BLACK));
            document.add(lname);
            
            Date d=new Date();
            SimpleDateFormat sdf1=new SimpleDateFormat("dd/mm/yyyy");
            
            Paragraph date=new Paragraph("Date : "+sdf1.format(d),FontFactory.getFont(font_name, Hobby2_font_size, Hobby2_style, BaseColor.BLACK));
            document.add(date);
            
        //5.last stage: close the document
         document.close();
         
         resp.sendRedirect("Profile.jsp");
        }
        catch(Exception e)
        {
           e.printStackTrace();
        }
        
        
    }
}
