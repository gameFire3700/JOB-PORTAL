/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sudhanshu.backend;

import java.util.Properties;
import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;

/**
 *
 * @author ASUS
 */
public class SendConfirmationMail 
{
    public static void sendConfirmationMail(String to_email,String subject1,String message1)
    {
        String from_email="sudhanshugaming37@gmail.com";
        String mail_password="_+($(#)urufjjd7789";
        
        //1. create a instance of property class
        Properties props=new Properties();
        
        String host="smtp.gmail.com";
        
         props.put("mail.smtp.auth", "true");
         props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", host);
        props.put("mail.smtp.port", "587");
        
        
        Session session=Session.getInstance(props , new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
               return new PasswordAuthentication(from_email,mail_password);
            }
            
        });
        
        try
        {
            Message mimemsg=new MimeMessage(session);
            mimemsg.setFrom(new InternetAddress(from_email));
            mimemsg.addRecipient(Message.RecipientType.TO, new InternetAddress(to_email));
            mimemsg.setSubject(subject1);
            mimemsg.setText(message1);
            
            Transport.send(mimemsg);
            
        }
        catch(Exception e)
        {
           System.out.print(e);
        }
        
    }
}
