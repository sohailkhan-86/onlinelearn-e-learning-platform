<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Student Registration Data Page</title>
</head>
<body>
<%
String username = request.getParameter("username");
String fname = request.getParameter("fname");
String lname = request.getParameter("lname");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String password = request.getParameter("password");
String fee = request.getParameter("fee");
String dob = request.getParameter("dob");
String city = request.getParameter("city");
String state = request.getParameter("state");
String gender = request.getParameter("gender");
String course = request.getParameter("course");
String address = request.getParameter("address");

	try{
	Connection dbs = Conn.getConn();
String data ="select 1 from studentregistration where email=?";
PreparedStatement ps = dbs.prepareStatement(data);
ps.setString(1, email);
	ResultSet rs = ps.executeQuery();
	if(rs.next())
	{
		out.print("<center><h3>You are already register with these email and password.</h3></center>");
		RequestDispatcher rd = request.getRequestDispatcher("StudentRegistration.jsp");
		rd.include(request, response);
	}else{
		String query ="insert into studentregistration(username,fname,lname,email,phone,password,fee,dob,city,state,gender,course,address) values (?,?,?,?,?,?,?,?,?,?,?,?,?)";
		ps = dbs.prepareStatement(query);
			ps.setString(1,username);
			ps.setString(2,fname);
			ps.setString(3,lname);
			ps.setString(4,email);
			ps.setString(5,phone);
			ps.setString(6,password);
			ps.setString(7,fee);
			ps.setString(8,dob);
			ps.setString(9,city);
			ps.setString(10,state);
			ps.setString(11,gender);
			ps.setString(12,course);
			ps.setString(13,address);
		int i = ps.executeUpdate();
		if(i>0)
		{
			out.print("<center><h3>Data inserted.</h3></center>");
			RequestDispatcher rd = request.getRequestDispatcher("StudentRegistration.jsp");
			rd.include(request, response);
		}else{
			out.print("<center><h3>Data not inserted.</h3></center>");
			RequestDispatcher rd = request.getRequestDispatcher("StudentRegistration.jsp");
			rd.include(request, response);
		}
	}
	}catch(Exception e)
	{
		e.printStackTrace();
	}
%>
</body>
</html>
