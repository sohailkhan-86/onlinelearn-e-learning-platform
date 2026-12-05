<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Login Form</title>
<link rel="shortcut icon" type="image/x-icon"
	href="assets/img/favicon.ico">
<%@include file="Navbar.jsp" %>
<style>
.card {
    box-sizing: border-box;
    height: 350px;
    width: 350px;
    background: linear-gradient(to right, #e0e0e0, #c7c7c7, #0072c9);
    border-radius: 10%;
    transition: background .25s ease, box-shadow .25s ease;
}
.card:hover {
    background: radial-gradient(#cff4fc, #fff3cd, #9eeaf9);
    box-shadow: 0 8px 24px rgba(0, 0, 0, .18);
}
.login-submit::before {
    display: none;
}
.login-submit {
    transition: background-color .2s ease, box-shadow .2s ease;
}
.login-submit, .login-submit:focus, .login-submit:focus-visible, .login-submit:active {
    background: #2d3092 !important;
    border-color: #2d3092 !important;
    color: #fff !important;
}
.login-submit:hover {
    background: #3e44ec !important;
    border-color: #3e44ec !important;
    color: #fff !important;
    box-shadow: 0 4px 12px rgba(45, 48, 146, .3);
}
.login-submit:active:hover {
    background: #2d3092 !important;
    border-color: #2d3092 !important;
    box-shadow: none;
}
</style>
</head>
<body>

<div class="container d-flex justify-content-center border rounded border-secondary shadow-lg">
<div class="row">

<div class="col-lg-6 col-12 d-flex justify-content-center">
<img src="images/login_image.png" height="600px" width="600px">
</div>

<div class="col-lg-6 col-12 mt-5 ps-5 d-flex justify-content-center">
<div class="card ml-5 px-5 py-3">
<form action="LoginData.jsp" method="post">
<div class="mb-3 col-12">
<label class="d-flex justify-content-center text-dark font-weight-bold">Sign in to your account</label>
<label for="form-floation">Email Address</label>
<input type="email" class="form-control bg-transparent border-white" placeholder="Enter your email" name="email" required>
</div>

<div class="mb-3 col-12">
<label for="form-floation">Password</label>
<input type="password" class="form-control bg-transparent border-white" placeholder="Enter Password" name="password" required>
</div>

<div class="p-3">
<button type="submit" class="btn btn-success w-100 login-submit"><b style="color:white; font-size:20px;">Log in</b></button>
</div>
</form>
<p style="color:black; padding-left:20px;">Don't have an account? <a href="RegistrationUser.jsp" style="color:blue;">Sign up</a></p>
</div>
</div>
</div>
</div>
</body>
</html>