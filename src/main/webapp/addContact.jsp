<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="component/allCss.jsp"%>
</head>
<body style="background-color: #e0ddd5;">
	<%@include file="component/navbar.jsp"%>

	<%
	if (user == null) {
		session.setAttribute("InvalidMsg", "Login Please..");
		response.sendRedirect("login.jsp");
	}
	%>

	<div class="container-fluid">
		<div class="row p-2">
			<div class="col-md-6 offset-md-3 mt-3">

				<div class="card">
					<div class="card-body">
						<h4 class="text-center text-primary">Add Contact Page</h4>

						<%
						String sucssMsg = (String) session.getAttribute("succMsg");
						String errorMsg = (String) session.getAttribute("failedMsg");
						if (sucssMsg != null) {
						%>
						<p class="text-success text-center"><%=sucssMsg%></p>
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
						
						<form action="addContact" method="post">
							<%
							if (user != null) {
							%>
							<input type="hidden" value="<%=user.getId()%>" name="userid" />
							<%
							}
							%>

							<div class="form-group">
								<label for="exampleInputEmail1">Enter Name</label> <input
									name="name" type="text" class="form-control"
									id="exampleInputEmail1" aria-describedby="emailHelp"
									placeholder="Enter your name">
							</div>
							<div class="form-group">
								<label for="exampleInputEmail1">Email address</label> <input
									name="emaill" type="email" class="form-control"
									id="exampleInputEmail1" aria-describedby="emailHelp"
									placeholder="Enter Email address">

							</div>

							<div class="form-group">
								<label for="phoneInput">Enter Phone No</label> <input
									name="phno" type="tel" class="form-control" id="phoneInput"
									aria-describedby="phoneHelp" placeholder="Enter phone number"
									maxlength="10" pattern="\d{10}" inputmode="numeric"
									oninput="this.value = this.value.replace(/[^0-9]/g, '').slice(0,10);" />
								<small id="phoneHelp" class="form-text text-muted">
									Please enter up to 10 digits only. </small>
							</div>

							<div class="form-group">
								<label for="exampleInputEmail1">About</label>
								<textarea type="textarea" class="form-control"
									id="exampleInputEmail1" aria-describedby="emailHelp"
									placeholder="Enter About" name="about"></textarea>

							</div>


							<div class="text-center">
								<button type="submit" class="btn btn-success">Save
									Contact</button>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
	<div style="margin-top: 70px">
		<%@include file="component/footer.jsp"%>
	</div>
</body>
</html>