<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<script type="text/javascript" src="js/bootstrap.js"></script>
</head>
<body>
<marquee direction="left" scrollamount="8" behaviour="scroll">
  <%
  try{
	  Connection dbs = Conn.getConn();
	  PreparedStatement ps = dbs.prepareStatement("select * from placement");
	  ResultSet rs = ps.executeQuery();
	  while(rs.next())
	  {
  %>
      <div class="card d-flex justify-content-center align-items-center m-3" style="width: 18rem; float:left; border-radius:10px; box-shadow:2px 3px black;">
      <img src="<%=request.getContextPath() + "/" + rs.getString("filename")%>" width="150" height="150" class="card-img-top"/>
  <div class="card-body">
    <h5 class="card-title"><%=rs.getString("name") %></h5>
    <p class="card-title">Company : <%=rs.getString("company") %></p>
    <p class="card-title">Package : <%=rs.getString("packages") %></p>
    <p class="card-text"><%=rs.getString("placementDetails") %></p>
    
  </div>
</div>    

    
    <%
	  }}catch(Exception e)
  {
		  e.printStackTrace();
  }
    %>

</marquee>
</body>
</html>