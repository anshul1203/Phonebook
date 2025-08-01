package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.daoImpl.contactDaoImpl;
import com.util.dbConnect;

@WebServlet("/delete")
public class DeleteContact extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
				int cid=Integer.parseInt(req.getParameter("cid"));
				
				contactDaoImpl dao = new contactDaoImpl(dbConnect.getConn());
				
				boolean f=dao.deleteContactById(cid);
				HttpSession session=req.getSession();
				if(f)
				{
					session.setAttribute("succMsg", "Contact Delete Successfully..");
					resp.sendRedirect("viewContact.jsp");
				}else {
					session.setAttribute("failedMsg", "Something went wrong on server..");
					resp.sendRedirect("viewContact.jsp");
				}
		
	}

}
