<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Show Registered course</title>
<link rel="shortcut icon" type="image/x-icon"
	href="../assets/img/favicon.ico">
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
    
	
</head>
<body>
<div class="container-fluid">
<center><h3>Show Registered Courses</h3></center>
<table class="table table-bordered table-hover">
<thead>
<tr>
<th scope="col">ID</th>
<th scope="col">Instructor Name</th>
<th scope="col">Course Tag</th>
<th scope="col">Courses</th>
<th scope="col">Duration</th>
<th scope="col">Course Discription</th>
<th scope="col">Action</th>
</tr>
</thead>

<tbody>


<%
try{
Connection dbs = Conn.getConn();
String query = "select * from registercourse";
PreparedStatement ps = dbs.prepareStatement(query);
ResultSet rs = ps.executeQuery();
while(rs.next())
{%>
	<tr>
	<td><%=rs.getString("id") %></td>
	<td><%=rs.getString("instructor_name") %></td>
	<td><%=rs.getString("course_tag") %></td>
	<td><%=rs.getString("courses") %></td>
	<td><%=rs.getString("duration") %></td>
	<td><%=rs.getString("course_discription") %></td>
	<td>
	<a class="btn btn-outline-danger m-1 p-3" href="DeleteCourseData.jsp?id=<%=rs.getString("id")%>" onclick="return confirm('Delete this course?');">Delete</a>
	</td>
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

</body>
</html>
