<%@ page import="com.entity.User"%>

<nav class="navbar navbar-expand-lg navbar-dark myColor"
	style="background-color: #2b8f5e">
	<a class="navbar-brand" href="index.jsp"><i
		class="fa-solid fa-phone"></i> DialBook</a>
	<button class="navbar-toggler" type="button" data-toggle="collapse"
		data-target="#navbarSupportedContent"
		aria-controls="navbarSupportedContent" aria-expanded="false"
		aria-label="Toggle navigation">
		<span class="navbar-toggler-icon"></span>
	</button>

	<div class="collapse navbar-collapse" id="navbarSupportedContent">
		<ul class="navbar-nav mr-auto">
			<li class="nav-item active"><a class="nav-link" href="index.jsp"><i
					class="fa-solid fa-house"></i> Home <span class="sr-only">(current)</span></a>
			</li>
			<li class="nav-item active"><a class="nav-link"
				href="addContact.jsp"><i class="fa-solid fa-plus"></i> Add Phone
					No</a></li>
			<li class="nav-item active"><a class="nav-link"
				href="viewContact.jsp"> <i class="fa-solid fa-eye"></i> View
					Contact
			</a></li>
		</ul>
		<%
		User user = (User) session.getAttribute("user");
		if (user == null) {
		%>
		<form class="form-inline my-2 my-lg-0">
			<a href="login.jsp" class="btn btn-light"><i
				class="fa-regular fa-user"></i> Login</a> <a href="register.jsp"
				class="btn btn-dark ml-2"><i class="fa-solid fa-user-plus"></i>
				SignIn</a>
		</form>
		<%
		} else {
		%>
		<form class="form-inline my-2 my-lg-0">
			<button class="btn btn-primary"><%=user.getName()%></button>
			<a data-toggle="modal" data-target="#exampleModalCenter"
				class="btn btn-light ml-2 text-black">Logout</a>
		</form>
		<%
		}
		%>

	</div>

<!-- Modal -->
	<div class="modal fade" id="exampleModalCenter" tabindex="-1"
		role="dialog" aria-labelledby="exampleModalCenterTitle"
		aria-hidden="true">
		<div class="modal-dialog modal-dialog-centered" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="exampleModalLongTitle">Alert!!</h5>
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body text-center">
				<h6>Do You Want Logout...</h6>
				<button type="button" class="btn btn-secondary"
						data-dismiss="modal">Close</button>
					<a href="logout" class="btn btn-primary">Logout</a>
				</div>
				<div class="modal-footer">
				</div>
			</div>
		</div>
	</div>	

</nav>