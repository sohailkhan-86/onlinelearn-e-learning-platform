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
<title>View Instructor Data</title>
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
</head>
<body>
<div class="container-fluid">
<div class="pt-5 pb-2">
    <center><h2>Uploaded Trainer Data</h2></center>
</div>
    <%
        try {
            Connection dbs = Conn.getConn();
            String query = "select * from instructordata";
            PreparedStatement st = dbs.prepareStatement(query);
            ResultSet rs = st.executeQuery();
    %>
    <table style="width:100%" class="table-bordered">
        <tr>
            <th>Name</th>
            <th>Skills</th>
            <th>Experience</th>
            <th>Image</th>
            <th>Action</th>
        </tr>
        <%
            while (rs.next()) {
            	 String name = rs.getString("name");
            	 String skill = rs.getString("skill");
            	 String exp = rs.getString("experience");
                String filename = rs.getString("filename");
                String id = rs.getString("id");
        %>
        <tr>
        <td><%=name %></td>
        <td><%=skill %></td>
        <td><%=exp %></td>
            <td><img src="<%=request.getContextPath() + "/" + filename%>" width="150" height="150"/></td>
            <td>
                <form method="post" action="DeleteInstructorData.jsp" class="m-0"
                      onsubmit="return confirm('Delete this instructor and their uploaded image?');">
                    <input type="hidden" name="id" value="<%=id%>">
                    <button type="submit" class="btn btn-outline-danger">Delete</button>
                </form>
            </td>
        </tr>
        <% } %>
    </table>
    <%
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    %>
    </div>

</body>
</html>
