<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Student Placement Page</title>

<style>
*{
	margin:0;
	padding:0;
}
.card #name,#packages,#company{
	width:300px;
	height:32px;
	margin-top:10px;
	margin-left:10px;
	background:transparent;
	border-bottom:1px solid white;
	border-top:none;
	border-left:none;
	border-right:none;
	color:white;
}

</style>


<link rel="shortcut icon" type="image/x-icon"
	href="../assets/img/favicon.ico">
	<%@include file="AdminNavbar.jsp" %>
</head>
<body>
<div class="main" style="width:90vw; height:90vh; margin-left:100px; background-position:center; background-size:cover;">

<div class="row d-flex justify-content-center">

<div class="card col-lg-3 col-md-6 col-8 mt-5" style="height: 450px; background:black; border-radius:25px;">
<div class="card-header d-flex justify-content-center" style="font-size: 22px; font-weight: 700; color: white;">Student Placement Details </div>
<form action="../PlacementServlet" method="post" enctype="multipart/form-data">
<input type="text" id="name" name="name" class="form-control" placeholder="Enter student name" required>
<input type="text" id="company" name="company" class="form-control" placeholder="Enter company name" required>
<input type="text" id="packages" name="packages" class="form-control" placeholder="Enter student package" required>

<textarea style="color:white;" rows="3" maxlength="250" name="placementDetails" class="form-control bg-transparent m-2" placeholder="Enter Placement Details"></textarea>
<input class="form-control bg-transparent" type="file" name="file">
<button type="submit" class="btn w-50 ml-80 mt-3">Submit</button>

</form>
</div>
</div>
</div>
</body>
</html>