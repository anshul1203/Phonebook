package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.daoImpl.userDaoImpl;
import com.entity.User;
import com.util.dbConnect;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email=req.getParameter("email");
		String pass=req.getParameter("password");
		
		System.out.println(email+" "+pass);
		
		userDaoImpl dao=new userDaoImpl(dbConnect.getConn());
		User u=dao.loginUser(email, pass);
		HttpSession session=req.getSession();
		if(u!=null)
		{
			session.setAttribute("user", u);
			resp.sendRedirect("index.jsp");
			// System.out.println("User is Available"+u);
		}
		else {
			session.setAttribute("InvalidMsg","Invalid Email & Password");
			resp.sendRedirect("login.jsp");
			// System.out.println("User is not Available"+u);
		}
		
	}

}
