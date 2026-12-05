<%@page import="java.sql.*"%>
<%@page import="com.databases.Conn"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String instructorName = request.getParameter("instructorName");
String courseTag = request.getParameter("courseTag");
String courses = request.getParameter("courses");
String duration = request.getParameter("duration");
String courseDiscription = request.getParameter("courseDiscription");

try{
	Connection dbs = Conn.getConn();
	String query ="insert into registercourse (instructor_name,course_tag,courses,duration,course_discription) value (?,?,?,?,?)";
	PreparedStatement ps = dbs.prepareStatement(query);
	ps.setString(1,instructorName);
	ps.setString(2,courseTag);
	ps.setString(3,courses);
	ps.setString(4,duration);
	ps.setString(5,courseDiscription);
	
	int i=ps.executeUpdate();
	if(i>0)
	{
		out.print("Data Inserted");
		RequestDispatcher rd = request.getRequestDispatcher("RegisterCoursePage.jsp");
		rd.include(request, response);
	}
	else{
		out.print("Data Not Inserted");
		RequestDispatcher rd = request.getRequestDispatcher("RegisterCoursePage.jsp");
		rd.include(request, response);
	}
}catch(Exception e){
	e.printStackTrace();
}
%>
</body>
</html>