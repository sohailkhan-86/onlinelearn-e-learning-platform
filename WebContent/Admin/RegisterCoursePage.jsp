<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Register Course Page</title>
<style>
	.card input::placeholder{
		color:white;
	}
	.card textarea::placeholder{
		color:white;
	}
	
	.card:hover{
		box-shadow:10px 12px 10px lightgreen;
	}
	
</style>
	<link rel="shortcut icon" type="image/x-icon"
	href="../assets/img/favicon.ico">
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
	<%@include file="AdminNavbar.jsp" %>

<div class="container">
<div class="row">
<div class="col-lg-8 col-12">
<div class="card m-3 bg-info p-3" style="height:500px; width:500px;">
<div class="card-header d-flex justify-content-center" style="font-size:25px; font-weight:700; color:white;">Register Course</div>
<form action="RegisterCourseData.jsp" method="post">
<input name="instructorName" class="form-control w-100 bg-transparent m-2" placeholder="Enter Instructor Name" required>

<select name="courseTag" class="form-control w-100 bg-transparent m-2" required>
<option>Select Your Course Tag</option>
<option value="IT">IT</option>
<option value="ELECTRONIC">Electronic</option>
<option value="CIVIL">Civil</option>
<option value="DESINIER">Desinier</option>
<option value="COMMERCE">Commerce</option>
</select>

<select name="courses" class="form-control w-100 bg-transparent m-2" required>
<option>Select Course</option>
<option value="Java">Java</option>
<option value="Java FullStack">Java Fullstack</option>
<option value="Python FullStack">Python Fullstack</option>
<option value="Dotnet FullStack">Dotnet Fullstack</option>
<option value="PHP">PHP</option>
<option value="Mern FullStack">Mern Fullstack</option>
<option value="Mean FullStack">Mean Fullstack</option>
<option value="C#">C#</option>
<option value="Android">Android</option>
</select>

<select name="duration" class="form-control w-100 bg-transparent m-2" required>
<option>Select Course Duration</option>
<option value="8 Months">8 Months</option>
<option value="6 Months">6 Months</option>
<option value="4 Months">4 Months</option>
<option value="3 Months">3 Months</option>
</select>

<textarea rows="4" cols="6" minlength="50" maxlength="250" name="courseDiscription" class="form-control bg-transparent m-2" placeholder="Enter Course Discription..."></textarea>



<button type="submit" class="btn w-50 ml-100">Submit</button>
</form>
</div>
</div>
</div>
</div>



<%@include file="../Footer.jsp" %>
</body>
</html>