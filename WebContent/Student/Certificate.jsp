<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Certificate</title>
<%@include file="StudentNavbar.jsp" %>
<style>
   
    .certificate {
      width: 800px;
      margin: auto;
      padding: 40px;
      border: 10px solid #003366;
      background: white;
      text-align: center;
    }
    .certificate h1 {
      font-size: 40px;
      color: #003366;
    }
    .certificate h2 {
      font-size: 28px;
      margin-top: 30px;
    }
    .certificate p {
      font-size: 18px;
      margin: 20px 0;
    }
    .certificate .footer {
      margin-top: 50px;
      display: flex;
      justify-content: space-between;
      font-size: 16px;
    }
    .signature {
      border-top: 1px solid #000;
      width: 200px;
      margin-top: 50px;
      text-align: center;
    }
  </style>
</head>
<body>
<%
String username = request.getParameter("username");
try{
	Connection dbs = Conn.getConn();
	PreparedStatement ps;
	ps = dbs.prepareStatement("select * from certificate where username=?");
	ps.setString(1, username);
	ResultSet rs = ps.executeQuery();
	if(rs.next())
	{
		%>
		

	<div class="certificate">
	<center><img src="../assets/img/logo/OnlineLearn.png" height="32px" width="160px"></center>
    <h1>Certificate of Completion</h1>
    <p>This is to certify that</p>
    <h2><%=rs.getString("fname") %> <%=rs.getString("lname") %></h2>
    <p>has successfully completed the</p>
    <h2><%=rs.getString("course") %> Development Course</h2>
    <p>Branch : <%=rs.getString("center") %></p>
    <p><strong>Batch Start Date:</strong> <%=rs.getString("sdate") %> &nbsp;&nbsp; | &nbsp;&nbsp; <strong>Batch End Date:</strong> <%=rs.getString("edate") %>
    <p><strong>Duration:</strong> 6 Months</p>
    <div class="footer">
      <div class="signature">
        Authorized Signatory<br>
        Online Learn
      </div>
    </div>
  </div>
  
  <%
	} else{
		%>
		<div style="display:flex; justify-content:center; align-items:center;">
		<center><h5>You don't have register for certificate!</h5></center>
		</div>
		<%	
		out.print("<center><h1>You dont have register for certificate!</h1><center>");
		response.sendRedirect("DownloadCertificate.jsp");
	}
	
}catch(Exception e)
{
	e.printStackTrace();
}
%>

</body>
</html>