package com.controller;

import javax.servlet.http.HttpServlet;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.daoImpl.userDaoImpl;
import com.entity.User;
import com.util.dbConnect;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet{
	
	public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException
	{
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		
		User u=new User(name,email,password);
		
		userDaoImpl dao=new userDaoImpl(dbConnect.getConn());
				boolean f=dao.userRegister(u);
		
	    HttpSession session=request.getSession();
		if(f)
		{
			session.setAttribute("sucssMsg","User Register successfully..");
			response.sendRedirect("register.jsp");
			// System.out.println("User Register successfully..");
		}
		else {
			session.setAttribute("errorMsg","Something wrong on server..");
			response.sendRedirect("register.jsp");
			// System.out.println("Something wrong on server..");
		}
		
	}

}
