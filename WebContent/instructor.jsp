<!doctype html>
<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<html class="no-js" lang="zxx">
<head>
    <meta charset="utf-8">
    <meta http-equiv="x-ua-compatible" content="ie=edge">
     <title> Instructor Data </title>
    <meta name="description" content="">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="manifest" href="site.webmanifest">
    <link rel="shortcut icon" type="image/x-icon" href="assets/img/favicon.ico">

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
	<%@include file="Navbar.jsp" %>
</head>
<body>
    <main>
        <!--? Hero Start -->
        <div class="slider-area ">
            <div class="slider-height2 d-flex align-items-center">
                <div class="container">
                    <div class="row">
                        <div class="col-xl-12">
                            <div class="hero-cap hero-cap2 text-center">
                                <h2>Instructors</h2>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Hero End -->
        <!--? Team Ara Start -->
        <div class="team-area pt-160 pb-160">
            <div class="container">
                <div class="row">
                
                <%
                try{
                Connection dbs = Conn.getConn();
                String query = "select * from instructordata";
                PreparedStatement ps = dbs.prepareStatement(query);
                ResultSet rs = ps.executeQuery();
                boolean hasInstructors = false;
                while(rs.next())
                {
                    hasInstructors = true;
                	
                %>
                
                    <div class="col-lg-3 col-sm-6">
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
                            <div class="team-caption border rounded-bottom">
                                <h3><%=rs.getString("name") %></h3>
                                <p><%=rs.getString("skill") %></p>
                            	<p>Experience : <%=rs.getString("experience") %></p>
                            </div>
                            
                        </div>
                    </div>
                    <% 
                    }
                    if (!hasInstructors) {
                    %>
                    <div class="col-12 text-center py-5">
                        <h3>Instructor profiles are being prepared</h3>
                        <p>Our faculty profiles will appear here once they are added.</p>
                        <a class="btn" href="contact.jsp">Contact us</a>
                    </div>
                    <%
                    }
                    }catch(Exception e)
                    {
                    e.printStackTrace();
                    %>
                    <div class="col-12 text-center py-5"><p>Instructor profiles are temporarily unavailable. Please try again later.</p></div>
                    <%
                    }
                    %>
                 
                </div>
            </div>
        </div>
        <!-- Team Ara End -->
    </main>
    <%@include file="Footer.jsp" %>
    </body>
</html>