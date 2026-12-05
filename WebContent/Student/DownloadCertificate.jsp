<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<%@include file="StudentNavbar.jsp" %>
</head>
<body>
<div class="container col-3">
<center><h3 style="color:black;">Download Certificate</h3></center>
<div class="card p-3">
<form action="Certificate.jsp" method="post">
<label>Enter Username</label>
<input name="username" class="form-control" placeholder="UserName" required>
<button type="submit" class="btn btn-sm m-3">Submit</button>
</form>
</div>
</div>
</body>
</html>