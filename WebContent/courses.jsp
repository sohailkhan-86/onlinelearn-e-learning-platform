<!doctype html>
<%@page import="java.sql.*"%>
<%@page import="com.databases.Conn"%>
<html class="no-js" lang="zxx">
<head>
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<title>Education | Template</title>
<meta name="description" content="">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="manifest" href="site.webmanifest">
<link rel="shortcut icon" type="image/x-icon"
	href="assets/img/favicon.ico">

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
<%@include file="Navbar.jsp"%>
</head>
<body>
	<main> <!--? Hero Start -->
	<div class="slider-area ">
		<div class="slider-height2 d-flex align-items-center">
			<div class="container">
				<div class="row">
					<div class="col-xl-12">
						<div class="hero-cap hero-cap2 text-center">
							<h2>All Courses</h2>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<!-- Hero End --> <!-- all-course Start -->
	<section class="all-course section-padding30">
		<!-- <div class="container">
			<div class="row">
				<div class="all-course-wrapper">
					Heading & Nav Button
					<div class="row mb-15">
						<div class="col-lg-12">
							<div class="properties__button mb-90">
								Nav Button 
								<nav>
									<div class="nav nav-tabs" id="nav-tab" role="tablist">
										<a class="nav-item nav-link active" id="nav-home-tab"
											data-toggle="tab" href="#nav-home" role="tab"
											aria-controls="nav-home" aria-selected="true">All</a> <a
											class="nav-item nav-link" id="nav-profile-tab"
											data-toggle="tab" href="#nav-profile" role="tab"
											aria-controls="nav-profile" aria-selected="false">Web</a> <a
											class="nav-item nav-link" id="nav-contact-tab"
											data-toggle="tab" href="#nav-contact" role="tab"
											aria-controls="nav-contact" aria-selected="false">Graphic</a>
										<a class="nav-item nav-link" id="nav-last-tab"
											data-toggle="tab" href="#nav-last" role="tab"
											aria-controls="nav-contact" aria-selected="false">Video</a> <a
											class="nav-item nav-link" id="nav-Sports" data-toggle="tab"
											href="#nav-nav-Sport" role="tab" aria-controls="nav-contact"
											aria-selected="false">Language</a>
									</div>
								</nav>
								End Nav Button 
							</div>
						</div>
					</div>
				</div>
			</div>
		</div> -->

<div class="popular-course py-4">
		<div class="container">
			<div class="row">
				<%
					try {
						Connection dbs = Conn.getConn();
						String query = "select * from registercourse";
						PreparedStatement ps = dbs.prepareStatement(query);
						ResultSet rs = ps.executeQuery();
						while (rs.next()) {
				%>
				<%-- <div class="col-lg-4 col-sm-6 col-12 mt-3">
					<div class="card"
						style="width: 100%; height: 100%; border-radius: 5%;">
						<div class="card-body">
							<p class="card-text" style="text-align: justify"><%=rs.getString("course_discription")%></p>
							<div>
							<h5 class="card-title"><%=rs.getString("instructor_name")%></h5>
							<span><%=rs.getString("duration")%></span>
							</div>
							<div class="course-cap-mid d-flex justify-content-between">
								<div class="course-ratting bg-warning">
									<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
										class="fas fa-star"></i> <i class="fas fa-star"></i> <i
										class="fas fa-star"></i>
								</div>
								<ul>
									<li>52 Review</li>
								</ul>
							</div>
							<div class="course-cap-bottom d-flex justify-content-between">
								<ul >
									<li><i class="ti-user"></i> 562</li>
									<li><i class="ti-heart"></i> 562</li>
								</ul>
								<span><a href="#"
									class="btn btn-warning btn-sm m-1 p-3">Read More</a></span>
							</div>

						</div>
					</div>
				</div>
 --%>				
 
		
				<div class="col-lg-4 col-md-6">
					<!-- Single course -->
					<div class="single-course mb-2 border rounded">
					<div class="course-caption">
						<div class="course-img">
							<p class=" text-justify"><%=rs.getString("course_discription")%></p>
						</div>
						
							<div class="course-cap-top">
								<h4>
									<a href="#"><%=rs.getString("courses")%></a>
								</h4>
							</div>
							<div class="course-cap-mid d-flex justify-content-between">
								<div class="course-ratting">
									<i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
										class="fas fa-star"></i> <i class="fas fa-star"></i> <i
										class="fas fa-star"></i>
								</div>
								<ul>
									<li><%=rs.getString("duration")%></li>
								</ul>
							</div>
							<div class="course-cap-bottom d-flex justify-content-between">
								<ul>
									<li><i class="ti-user"></i> 562</li>
									<li><i class="ti-heart"></i> 562</li>
								</ul>
								<span><h5><%=rs.getString("instructor_name")%></h5></span>
							</div>
						</div>
					</div>
				</div>
				
 
 <%
					}
					} catch (Exception e) {
						e.printStackTrace();
					}
				%>
				</div>
			</div>
		</div>
	</section>
	<!-- all-course End --> </main>
	<%@include file="ContactTab.jsp" %>
	<%@include file="Footer.jsp"%>
</body>
</html>