<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
     import="java.sql.Connection,com.util.dbConnect, com.entity.User" %>
     
<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>DialBook</title>
<%@include file="component/allCss.jsp" %>
<style type="text/css">
<%-- .back-img{background color
background: url("img/image1.jpg");
width : 100%;
height: 80vh;
background-repeat : no-repeat;
background-size : cover;
}  --%>
</style>

</head>
<body style="background-color: #e0ddd5;">
<%@include file="component/navbar.jsp" %>

<div class="container-fluid back-img text-center text-success">
   <h1>Welcome to DialBook</h1>
</div>


<div style="margin-top:33%">
<%@include file="component/footer.jsp" %>
</div>
</body>
</html>