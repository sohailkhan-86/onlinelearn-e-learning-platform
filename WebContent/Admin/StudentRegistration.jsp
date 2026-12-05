<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<title>Student Registration</title>

<style>
*{
	margin:0;
	padding:0;
}
.card #fname,#lname,#email,#phone,#password,#fee,#dob,#city,#state,#course{
	width:300px;
	height:32px;
	float:left;
	margin-top:10px;
	margin-left:15px;
	background:transparent;
	border-bottom:1px solid white;
	border-top:none;
	border-left:none;
	border-right:none;
	color:white;

}
.card input:focus{
	outline:none;
}
#gender{
	width:55px;
	color:white;
	float:left;
	margin-top:20px;
	font-size:13px;
	font-weight:600;
}
#username, #address, #course{
	width:600px;
	margin-left:15px;
	float:left;
	margin-top:10px;
	background:transparent;
	border-bottom:1px solid white;
	border-top:none;
	border-left:none;
	border-right:none;
	color:white;

}
.card ::placeholder{
	color:white;
}
option{
	color:black;
}
.aha a{
	text-decoration:none;
	color:orange;
}
</style>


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
    <%@include file="AdminNavbar.jsp" %>
</head>
<body>

<div class="main" style="width:90vw; height:90vh; margin-left:100px; background-position:center; background-size:cover;">


<div class="row d-flex justify-content-center">

<div class="card col-lg-6 col-12 mt-5" style="height: 550px; width:550px; float:left; background:black; border-radius:25px;">
<div class="card-header d-flex justify-content-center" style="font-size: 22px; font-weight: 700; color: white;">Registration User </div>
<form action="StudentRegistrationData.jsp" method="post">
<input type="text" id="username" name="username" class="form-control" placeholder="Enter your username" required>
<input type="text" id="fname" name="fname" class="form-control" placeholder="Enter your first name" required>
<input type="text" id="lname" name="lname" class="form-control" placeholder="Enter your last name" required>
<input type="email" id="email" name="email" class="form-control" placeholder="Enter your email" required>
<input type="tel" id="phone" name="phone" class="form-control" placeholder="Enter your phone" pattern="[6-9]{1}[0-9]{9}" required>
<input type="password" id="password" name="password" class="form-control" placeholder="Enter your password" required>
<input type="text" id="fee" name="fee" class="form-control" placeholder="Enter fee" required>




<input type="date" id="dob" name="dob" class="form-control">

<input type="text" id="city" name="city" class="form-control" placeholder="Enter your city" required>

<select name="state" id="state" class="form-control" required>
<option>Select Your State</option>
<option id="statename" value="Bihar">Bihar</option>
<option id="statename" value="Uttar Pradesh">UP</option>
<option id="statename" value="Madhya Pradesh">MP</option>
<option id="statename" value="Delhi">Delhi</option>
<option id="statename" value="Jharkhand">Jharkhand</option>
<option id="statename" value="Haryana">Haryana</option>
</select>

<input type="radio" id="gender" name="gender" value="male" checked>
<label for="male" id="gender">Male</label>
<input type="radio" id="gender" name="gender" value="female">
<label for="female" id="gender">Female</label>
<input type="radio" id="gender" name="gender" value="other">
<label for="other" id="gender">Other</label>

<select name="course" id="course" class="form-control"  required>
<option>Course</option>
<option value="java">Java</option>
<option value="java fullstack">Java Fullstack</option>
<option value="python fullstack">Python Fullstack</option>
<option value="dotnet fullstack">Dotnet Fullstack</option>
<option value="php">PHP</option>
<option value="mern fullstack">Mern Fullstack</option>
<option value="mean fullstack">Mean Fullstack</option>
<option value="c#">C#</option>
<option value="android">Android</option>
</select>




<input type="text" id="address" name="address" class="form-control" placeholder="Enter here your full address" required>

<button type="submit" id="registerbtn" class="btn btn-outline-success btn-sm w-50 mb-1" style="height:40px; font-weight:700; font-size:20px; float:left; margin-top: 40px; margin-left: 120px;">Register</button>

</form>
</div>

<div class="col-lg-6 col-12 mt-5">
    <div class="card ms-5" style="height:600px; width:600px; float:left; border:none;">
    <img src="../images/register.png" height="100%" width="100%">
    </div>
</div>


</div>
</div>

<%@include file="../Footer.jsp" %>
</body>
</html>