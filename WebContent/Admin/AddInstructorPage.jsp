<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<title>Add Instructor Data</title>
<meta name="description" content="">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="manifest" href="site.webmanifest">
<link rel="shortcut icon" type="image/x-icon"
	href="../assets/img/favicon.ico">
<!-- CSS here -->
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
    <%@include file="AdminNavbar.jsp" %>
</head>
<body>
<div class="container">
<div class="row">
<div class="col-lg-8 col-12">
<div class="card m-3 bg-info p-3" style="height:450px; width:500px;">
<div class="card-header d-flex justify-content-center" style="font-size:25px; font-weight:700; color:white;">Register Trainer Details</div>
<form action="../FileUploadServlet" method="post" enctype="multipart/form-data">
<input name="instructorName" class="form-control w-100 bg-transparent m-2" placeholder="Enter Instructor Name" required>
<input name="technicalSkill" class="form-control w-100 bg-transparent m-2" placeholder="Enter Technical Skill" required>

<textarea rows="4" cols="6" maxlength="250" name="experience" class="form-control bg-transparent m-2" placeholder="Enter Trainer Experience"></textarea>
<input class="form-control bg-transparent" type="file" name="file">
<button type="submit" class="btn w-50 ml-100 mt-3">Submit</button>
</form>
</div>
</div>
</div>
</div>

<%@include file="../Footer.jsp" %>

</body>
</html>