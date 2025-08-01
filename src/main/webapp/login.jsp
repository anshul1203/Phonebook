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
	<div class="container-fluid">
		<div class="row p-2">
			<div class="col-md-4 offset-md-4 mt-3">

				<div class="card">
					<div class="card-body">
						<h4 class="text-center text-primary">Login Page</h4>
						<%
						String InvalidMsg = (String) session.getAttribute("InvalidMsg");
						if (InvalidMsg != null) {
						%>
						<p class="text-danger text-center"><%=InvalidMsg%></p>
						<%
						session.removeAttribute("InvalidMsg");
						}
						%>

						<%
						String logMsg = (String) session.getAttribute("logMsg");
						if (logMsg != null) {
						%>
						<p class="text-primary text-center"><%=logMsg%></p>
						<%
						session.removeAttribute("logMsg");
						}
						%>
						<form action="login" method="post">


							<div class="form-group">
								<label for="exampleInputEmail1">Email address</label> <input
									name="email" type="email" class="form-control"
									id="exampleInputEmail1" aria-describedby="emailHelp">

							</div>
							<div class="form-group">
								<label for="exampleInputPassword1">Password</label> <input
									name="password" type="password" class="form-control"
									id="exampleInputPassword1">

							</div>
							<div class="text-center">
								<button type="submit" class="btn btn-success">Login</button>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
	<div style="margin-top: 155px">
		<%@include file="component/footer.jsp"%>
	</div>
</body>
</html>