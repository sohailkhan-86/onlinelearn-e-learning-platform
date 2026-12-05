<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Our Teacher</title>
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

<!--? Team Ara Start -->
	<div class="team-area pt-160 pb-160 section-bg"
		data-background="assets/img/gallery/section_bg02.png">
		<div class="container">
			<div class="row justify-content-center">
				<div class="cl-xl-7 col-lg-8 col-md-10">
					<!-- Section Tittle -->
					<div class="section-tittle section-tittle2 text-center mb-70">
						<span>More About Our Faculty</span>
						<h2>Our Best Teachers</h2>
					</div>
				</div>
			</div>
			<div class="row">
			<%
                try{
                Connection dbs = Conn.getConn();
                String query = "select * from instructordata where skill in ('Java FullStack','Mern FullStack','Python FullStack','Android')";
                PreparedStatement ps = dbs.prepareStatement(query);
                ResultSet rs = ps.executeQuery();
                while(rs.next())
                {
                	
                %>
				<div class="col-lg-3 col-md-6 col-sm-6">
					<div class="single-team mb-30">
						<div class="team-img">
							<img src="<%=request.getContextPath() + "/" + rs.getString("filename")%>" width="200" height="200"/>
							<!-- Blog Social -->
							<ul class="team-social">
								<li><a href="#"><i class="fab fa-facebook-f"></i></a></li>
								<li><a href="#"><i class="fab fa-twitter"></i></a></li>
								<li><a href="#"><i class="fas fa-globe"></i></a></li>
							</ul>
						</div>
						<div class="team-caption">
							<h3>
								<a href="#"><%=rs.getString("name") %></a>
							</h3>
							<p>Experience : <%=rs.getString("experience") %></p>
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
					<div class="browse-btn2 text-center mt-70">
						<a href="instructor.jsp" class="btn white-btn">View All
							Faculty</a>
					</div>
				</div>
			</div>
		</div>
	</div>






 	<script src="./assets/js/vendor/modernizr-3.5.0.min.js"></script>
    <!-- Jquery, Popper, Bootstrap -->
    <script src="./assets/js/vendor/jquery-1.12.4.min.js"></script>
    <script src="./assets/js/popper.min.js"></script>
    <script src="./assets/js/bootstrap.min.js"></script>
    <!-- Jquery Mobile Menu -->
    <script src="./assets/js/jquery.slicknav.min.js"></script>

    <!-- Jquery Slick , Owl-Carousel Plugins -->
    <script src="./assets/js/owl.carousel.min.js"></script>
    <script src="./assets/js/slick.min.js"></script>
    <!-- One Page, Animated-HeadLin -->
    <script src="./assets/js/wow.min.js"></script>
    <script src="./assets/js/animated.headline.js"></script>
    <script src="./assets/js/jquery.magnific-popup.js"></script>

    <!-- Date Picker -->
    <script src="./assets/js/gijgo.min.js"></script>
    <!-- Nice-select, sticky -->
    <script src="./assets/js/jquery.nice-select.min.js"></script>
    <script src="./assets/js/jquery.sticky.js"></script>
    
    <!-- counter , waypoint -->
    <script src="./assets/js/jquery.counterup.min.js"></script>
    <script src="./assets/js/waypoints.min.js"></script>
    
    <!-- contact js -->
    <script src="./assets/js/contact.js"></script>
    <script src="./assets/js/jquery.form.js"></script>
    <script src="./assets/js/jquery.validate.min.js"></script>
    <script src="./assets/js/mail-script.js"></script>
    <script src="./assets/js/jquery.ajaxchimp.min.js"></script>
    
    <!-- Jquery Plugins, main Jquery -->	
    <script src="./assets/js/plugins.js"></script>
    <script src="./assets/js/main.js"></script>
    
    
</body>
</html>