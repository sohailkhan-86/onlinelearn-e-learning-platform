<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Contact Data</title>
</head>
<body>
<%
String name = request.getParameter("name");
String email = request.getParameter("email");
String subject = request.getParameter("subject");
String message = request.getParameter("message");
try{
	Connection dbs = Conn.getConn();
	String query = "insert into contactdetails (name,email,subject,message) value (?,?,?,?)";
	PreparedStatement ps = dbs.prepareStatement(query);
	ps.setString(1, name);
	ps.setString(2, email);
	ps.setString(3, subject);
	ps.setString(4, message);
	int i = ps.executeUpdate();
	if(i>0)
	{
		response.sendRedirect("../contact.jsp");
	}
	
}catch(Exception e)
{
	e.printStackTrace();
}
%>
</body>
</html>