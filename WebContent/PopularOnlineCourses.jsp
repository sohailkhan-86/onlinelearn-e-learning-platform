<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Online Courses</title>
<!-- CSS here -->
<link rel="stylesheet" href="assets/css/bootstrap.min.css">
<link rel="stylesheet" href="assets/css/owl.carousel.min.css">
<link rel="stylesheet" href="assets/css/slicknav.css">
<link rel="stylesheet" href="assets/css/flaticon.css">
<link rel="stylesheet" href="assets/css/gijgo.css">
<link rel="stylesheet" href="assets/css/animate.min.css">
<link rel="stylesheet" href="assets/css/magnific-popup.css">
<link rel="stylesheet" href="assets/css/fontawesome-all.min.css">
<link rel="stylesheet" href="assets/css/themify-icons.css">
<link rel="stylesheet" href="assets/css/slick.css">
<link rel="stylesheet" href="assets/css/nice-select.css">
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>

<!--? Categories Area Start -->
	<div class="categories-area py-5">
		<div class="container">
			<div class="row justify-content-sm-center">
				<div class="col-lg-8 col-md-10">
					<!-- Section Tittle -->
					<div class="section-tittle text-center mb-70">
						<span>Popular Online Courses</span>
						<h2>Let's Explore Courses</h2>
					</div>
				</div>
			</div>
			<div class="row">
				<%
				try{
				Connection dbs = Conn.getConn();
				String query = "select * from registercourse where courses in ('Java FullStack','Mern FullStack','Mean FullStack')";
				PreparedStatement ps = dbs.prepareStatement(query);
				ResultSet rs = ps.executeQuery();
				while(rs.next())
				{%>
				<div class="col-lg-4 col-sm-6">
					<div class="single-cat border rounded shadow" style="height:100%; width:100%;">
						
						<div class="cat-cap">
							<h5>
								<a href="#"><%=rs.getString("courses") %></a>
							</h5>
							<h5>
								<%=rs.getString("duration") %>
							</h5>
							
							<p style="text-align:justify;"><%=rs.getString("course_discription") %></p>
							<a href="#" class="read-more1">Read More ></a>
						</div>
					</div>
				</div>
					<%
					}}catch(Exception e)
					{
						e.printStackTrace();
					}
%>
			</div>
			<!-- Section Button -->
			<div class="row">
				<div class="col-lg-12">
					<div class="browse-btn2 text-center mt-50">
						<a href="courses.jsp" class="btn">Find More Courses</a>
					</div>
				</div>
			</div>
		</div>
	</div>


 
</body>
</html>