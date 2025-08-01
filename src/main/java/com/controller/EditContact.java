package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.daoImpl.contactDaoImpl;
import com.entity.Contact;
import com.util.dbConnect;

@WebServlet("/update")
public class EditContact extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int cid = Integer.parseInt(req.getParameter("cid"));
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String phno = req.getParameter("phno");
		String about = req.getParameter("about");

		Contact c = new Contact();
		c.setId(cid);
		c.setName(name);
		c.setEmail(email);	
		c.setPhno(phno);
		c.setAbout(about);
		contactDaoImpl dao = new contactDaoImpl(dbConnect.getConn());
		HttpSession session=req.getSession();       
	       boolean f=dao.updateContact(c);
	       if(f)
	       {
	    	     session.setAttribute("succMsg", "Your contact updated Successfully..");
	    	     resp.sendRedirect("viewContact.jsp");
	       }
	       else {
	  	     session.setAttribute("failedMsg", "Something went wrong on server..");
	  	     resp.sendRedirect("editContact.jsp?cid="+cid);
	   	   
	       }
	}

}
