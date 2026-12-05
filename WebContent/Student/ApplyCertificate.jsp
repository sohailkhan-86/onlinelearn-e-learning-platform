<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Apply Certificate</title>
<link rel="shortcut icon" type="image/x-icon"
	href="assets/img/favicon.ico">
<%@include file="StudentNavbar.jsp" %>
<style>
*{
	margin:0;
	padding:0;
}

.card #username, #fname,#lname,#email,#phone,#course,#center,#sdate,#edate{
	width:300px;
	height:32px;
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
</head>
<body>

<div class="main" style="width:90vw; height:90vh; margin-left:100px; background-position:center; background-size:cover;">


<div class="row d-flex justify-content-center">

<div class="card col-lg-3 col-5 mt-5 bg-dark">
<div class="card-header d-flex justify-content-center" style="font-size: 22px; font-weight: 700; color: white;">Apply Certificate </div>
<form action="../ApplyCertif" method="post">
<input type="text" id="username" name="username" class="form-control" placeholder="Enter your username" required>
<input type="text" id="fname" name="fname" class="form-control" placeholder="Enter your first name" required>
<input type="text" id="lname" name="lname" class="form-control" placeholder="Enter your last name" required>
<input type="email" id="email" name="email" class="form-control" placeholder="Enter your email" required>
<input type="tel" id="phone" name="phone" class="form-control" placeholder="Enter your phone" pattern="[6-9]{1}[0-9]{9}" required>

<input type="text" id="center" name="center" class="form-control" placeholder="Enter your center" required>




<select name="course" id="course" class="form-control"  required>
<option>Course</option>
<option value="Java">Java</option>
<option value="Java Fullstack">Java Fullstack</option>
<option value="Python Fullstack">Python Fullstack</option>
<option value="Dotnet Fullstack">Dotnet Fullstack</option>
<option value="PHP">PHP</option>
<option value="Mern Fullstack">Mern Fullstack</option>
<option value="Mean Fullstack">Mean Fullstack</option>
<option value="C#">C#</option>
<option value="Android">Android</option>
</select>

<label class="text-light mt-3 ml-3 mb-0">Batch Start End Date</label>
<input type="date" id="sdate" name="sdate" class="form-control">
<input type="date" id="edate" name="edate" class="form-control">


<button type="submit" class="btn-outline-success w-50 m-1 mt-3 ml-5">Send Request</button>
<button type="reset" class="btn-outline-success w-50 m-1 ml-5">Reset</button>


</form>
</div>

<div class="col-lg-6 col-12 mt-5 d-flex justify-content-center">
    <div class="card ms-5" style="height:550px; width:550px; float:left; border:none; margin-left:150px;">
    <img src="../images/register.png" height="100%" width="100%">
    </div>
</div>


</div>
</div>

</body>
</html>