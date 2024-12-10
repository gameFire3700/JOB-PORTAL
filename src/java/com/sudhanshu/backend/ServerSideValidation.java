/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.sudhanshu.backend;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 *
 * @author ASUS
 */
public class ServerSideValidation 
{
    private Pattern name;
    private Pattern email;
    private Pattern password;
    
    private Matcher matcher;
    
    private static final String NAME_PATTERN="^[a-zA-Z ]{5,30}$";
    private static final String EMAIL_PATTERN="^([a-zA-Z0-9])(([a-zA-Z0-9])*([\\._\\+-])*([a-zA-Z0-9]))*@(([a-zA-Z0-9\\-])+(\\.))+([a-zA-Z]{2,4})+$";
    private static final String PASSWORD_PATTERN="^(?=.*[0-9])(?=.*[!@#$%^&*])[a-zA-Z0-9!@#$%^&*]{6,16}$";
    
    public ServerSideValidation()
    {
         name= Pattern.compile(NAME_PATTERN);
         email= Pattern.compile(EMAIL_PATTERN);
         password= Pattern.compile(PASSWORD_PATTERN);
         
    }
    
    public boolean nameValidate(final String name1)
    {
        matcher = name.matcher(name1);
        return matcher.matches();
    }
    
    public boolean emailValidate(final String email1)
    {
        matcher = email.matcher(email1);
        return matcher.matches();
    }
    
    public boolean passwordValidate(final String pass1)
    {
        matcher = password.matcher(pass1);
        return matcher.matches();
    }
}
