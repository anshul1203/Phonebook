<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"
	import="java.util.List, com.entity.Contact,com.util.dbConnect,com.daoImpl.contactDaoImpl"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<%@include file="component/allCss.jsp"%>
<style type="text/css">
.crd-ho:hover {
	background-color: #b5b4b1;
}
</style>

</head>
<body>
	<%@include file="component/navbar.jsp"%>

	<%
	if (user == null) {
			session.setAttribute("InvalidMsg", "Login Please..");
			response.sendRedirect("login.jsp");
		}
	%>

	<%
	String succMsg = (String) session.getAttribute("succMsg");
		String errorMsg = (String) session.getAttribute("failedMsg");
		if (succMsg != null) {
	%>
	<div class="alert alert-primary" role="alert"><%=succMsg%></div>
	<%
	session.removeAttribute("succMsg");
		}
		if (errorMsg != null) {
	%>
	<p class="text-danger text-center"><%=errorMsg%></p>
	<%
	session.removeAttribute("failedMsg");
		}
	%>

	<div class="container">
		<div class="row p-4">


			<%
			if (user != null) {

					contactDaoImpl dao = new contactDaoImpl(dbConnect.getConn());
					List<Contact> contact = dao.getAllContact(user.getId());

					for (Contact c : contact) {
			%>
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body">
						<h5>
							Name :
							<%=c.getName()%></h5>
						<p>
							Ph no:
							<%=c.getPhno()%></p>
						<p>
							Email:
							<%=c.getEmail()%></p>
						<p>
							About:
							<%=c.getAbout()%></p>
						<div class="text-center">
							<a href="editcontact.jsp?cid=<%=c.getId()%>"
								class="btn btn-primary btn-sm text-white">Edit</a> <a
								href="delete?cid=<%=c.getId()%>"
								class="btn btn-danger btn-sm text-white">Delete</a>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			}
			%>



		</div>
	</div>

</body>
</html>