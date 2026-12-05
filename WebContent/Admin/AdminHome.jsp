<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin Home Page</title>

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
     <%@include file="AdminNavbar.jsp" %>
   
</head>
<body>
<%
session = request.getSession();
String email = (String) session.getAttribute("email");
if (email == null || email.trim().isEmpty()) {
    response.sendRedirect("../Login.jsp");
    return;
}
out.print("Welcome " + email);
%>
<div class="py-5">
<%@include file="ShowCourses.jsp" %>
</div>

<div class="py-5">
<%@include file="ViewInstructorData.jsp" %>
</div>

<div class="py-5">
<%@include file="ShowContactData.jsp" %>
</div>




<%@include file="../Footer.jsp" %>
    
</body>
</html>