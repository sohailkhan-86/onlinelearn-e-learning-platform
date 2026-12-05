<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<title>Student Details</title>
<meta name="description" content="">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="manifest" href="site.webmanifest">
<link rel="shortcut icon" type="image/x-icon"
	href="../assets/img/favicon.ico">
<!-- CSS here -->
    <link rel="stylesheet" href="../assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="../assets/css/owl.carousel.min.css">
    <link rel="stylesheet" href="../assets/css/slicknav.css">
    <link rel="stylesheet" href="../assets/css/animate.min.css">
    <link rel="stylesheet" href="../assets/css/magnific-popup.css">
    <link rel="stylesheet" href="../assets/css/fontawesome-all.min.css">
    <link rel="stylesheet" href="../assets/css/themify-icons.css">
    <link rel="stylesheet" href="../assets/css/themify-icons.css">
    <link rel="stylesheet" href="../assets/css/slick.css">
    <link rel="stylesheet" href="../assets/css/nice-select.css">
    <link rel="stylesheet" href="../assets/css/style.css">
    <%@include file="AdminNavbar.jsp" %>
</head>
<body>

<div class="container-fluid py-5">
<center><h3>Student Details</h3></center>
<table class="table table-bordered table-hover">
<thead>
<tr>
<th scope="col">UserName</th>
<th scope="col">Name</th>
<th scope="col">email</th>
<th scope="col">phone</th>
<th scope="col">password</th>
<th scope="col">fee</th>
<th scope="col">dob</th>
<th scope="col">city</th>
<th scope="col">state</th>
<th scope="col">gender</th>
<th scope="col">course</th>
<th scope="col">address</th>

</tr>
</thead>

<tbody>

<%
try{
Connection dbs = Conn.getConn();
String query = "select * from studentRegistration";
PreparedStatement ps = dbs.prepareStatement(query);
ResultSet rs = ps.executeQuery();
while(rs.next())
{%>
	<tr>
	<td><%=rs.getString("username") %></td>
	<td><%=rs.getString("fname") %> <%=rs.getString("lname") %></td>
	<td><%=rs.getString("email") %></td>
	<td><%=rs.getString("phone") %></td>
	<td><%=rs.getString("password") %></td>
	<td><%=rs.getString("fee") %></td>
	<td><%=rs.getString("dob") %></td>
	<td><%=rs.getString("city") %></td>
	<td><%=rs.getString("state") %></td>
	<td><%=rs.getString("gender") %></td>
	<td><%=rs.getString("course") %></td>
	<td><%=rs.getString("address") %></td>
	
	</tr>
	<%
}}catch(Exception e)
{
	e.printStackTrace();
}
%>

</tbody>
</table>
</div>


<%@include file="../Footer.jsp" %>
</body>
</html>