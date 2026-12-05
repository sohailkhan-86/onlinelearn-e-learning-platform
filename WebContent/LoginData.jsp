<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Login Data</title>
</head>
<body>
<%
String email = request.getParameter("email");
String password = request.getParameter("password");
String configuredAdminPassword = System.getProperty("onlinelearn.admin.password");
if(email != null && password != null && configuredAdminPassword != null
        && !configuredAdminPassword.trim().isEmpty()
        && email.equalsIgnoreCase("admin@gmail.com")
        && password.equals(configuredAdminPassword))
{
	session = request.getSession();
	session.setAttribute("email",email);
	response.sendRedirect("Admin/AdminHome.jsp");
}
else{
	try{
		Connection dbs = Conn.getConn();
		String data ="select * from studentregistration where email=? and password=?";
		PreparedStatement ps = dbs.prepareStatement(data);
		ps.setString(1, email);
		ps.setString(2,password);
		ResultSet rs = ps.executeQuery();
		if(rs.next())
		{
			session = request.getSession();
			session.setAttribute("email",email);
			response.sendRedirect("Student/StudentHome.jsp");
		}
		else
		{
			response.sendRedirect("Login.jsp?error=Invalid+email+or+password");
		}
	}catch(Exception e)
	{
		e.printStackTrace();
	}
}

%>
</body>
</html>
