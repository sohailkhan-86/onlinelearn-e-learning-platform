<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<title>Admin Navbar</title>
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
</head>
<body>
<div class="container-fluid">
   <!--? Preloader Start -->
    <div id="preloader-active">
        <div class="preloader d-flex align-items-center justify-content-center">
            <div class="preloader-inner position-relative">
                <div class="preloader-circle"></div>
                <div class="preloader-img pere-text">
                    <img src="../assets/img/logo/LearnLoder.png" alt="">
                </div>
            </div>
        </div>
    </div>
    <!-- Preloader Start -->
  <header>
        <!-- Header Start -->
        <div class="header-area">
            <div class="main-header ">
                <div class="header-top d-none d-lg-block">
                    <!-- Left Social -->
                     
                    <div class="header-left-social">
                        <ul class="header-social">    
                            <li><a href="#"><i class="fab fa-twitter"></i></a></li>
                            <li><a href="https://www.facebook.com/sai4ull"><i class="fab fa-facebook-f"></i></a></li>
                            <li><a href="https://www.linkedin.com/in/sohail-khan-403302310/"><i class="fab fa-linkedin-in"></i></a></li>
                            <li> <a href="http://google.com/?zx=1795346405423"><i class="fab fa-google-plus-g"></i></a></li>
                        </ul>
                    </div>
          
                        <div class="col-xl-12">
                            <div class="row d-flex justify-content-between align-items-center">
                                <div class="header-info-left">
                                    <ul>     
                                        <li>sohailkhan@gmail.com</li>
                                        <li>01234 56789</li>
                                    </ul>
                                </div>
                                <div class="header-info-right">
                                    <ul> 
                                    <li><a href="AdminLogout.jsp">Logout</a></li>   
                                        <!-- <li><a href="StudentRegistration.jsp"><i class="ti-lock"></i>Student Register</a></li> -->
                                    </ul>
                                </div>
                            </div>
                        </div>
                    
                </div>
                <div class="header-bottom header-sticky">
                    <!-- Logo -->
                    <div class="logo d-none d-lg-block bg-transparent">
                        <a href="../index.jpg"><img src="../assets/img/logo/OnlineLearn.png" alt="" height="32px" width="160px"></a>
                    </div>
                    <div class="container">
                        <div class="menu-wrapper">
                            
                            <!-- Main-menu -->
                            <div class="main-menu d-none d-lg-block">
                                <nav>
                                    <ul id="navigation">                                                                                          
                                        <li><a href="AdminHome.jsp">Home</a></li>
                                        
                                       <li><a href="#">Course</a>
                                            <ul class="submenu">
                                                <li><a href="RegisterCoursePage.jsp">Register Courses</a></li>
                                                <li><a href="ShowCourses.jsp">View Courses</a></li>
                                            </ul>
                                        </li>
                                        
                                        <li><a href="#">Instructor</a>
                                            <ul class="submenu">
                                                <li><a href="AddInstructorPage.jsp">Add Instructors</a></li>
                                                <li><a href="ViewInstructorData.jsp">View Instructors</a></li>
                                            </ul>
                                        </li>
                                        
                                        <li><a href="#">Student</a>
                                            <ul class="submenu">
                                                <li><a href="StudentRegistration.jsp">Student Registration</a></li>
                                                <li><a href="StudentDataShow.jsp">Student Data</a></li>
                                            </ul>
                                        </li>
                                        
                                        <li><a href="#">Placement</a>
                                            <ul class="submenu">
                                                <li><a href="StudentPlacementPage.jsp">Student Placement</a></li>
                                                
                                            </ul>
                                        </li>
                                        
                                        
                                        
                                        
                                    </ul>
                                </nav>
                            </div>
                            <!-- Header-btn -->
                            <div class="header-search d-none d-lg-block">
                                <form action="#" class="form-box f-right ">
                                    <input type="text" name="Search" placeholder="Search Courses">
                                    <div class="search-icon">
                                        <i class="fas fa-search special-tag"></i>
                                    </div>
                                </form>
                            </div>
                        </div>
                        <!-- Mobile Menu -->
                        <div class="col-12">
                            <div class="mobile_menu d-block d-lg-none"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Header End -->
    </header>
    <!-- JS here -->
</div>
    <script src=".././assets/js/vendor/modernizr-3.5.0.min.js"></script>
    <!-- Jquery, Popper, Bootstrap -->
    <script src=".././assets/js/vendor/jquery-1.12.4.min.js"></script>
    <script src=".././assets/js/popper.min.js"></script>
    <script src=".././assets/js/bootstrap.min.js"></script>
    <!-- Jquery Mobile Menu -->
    <script src=".././assets/js/jquery.slicknav.min.js"></script>

    <!-- Jquery Slick , Owl-Carousel Plugins -->
    <script src=".././assets/js/owl.carousel.min.js"></script>
    <script src=".././assets/js/slick.min.js"></script>
    <!-- One Page, Animated-HeadLin -->
    <script src=".././assets/js/wow.min.js"></script>
    <script src=".././assets/js/animated.headline.js"></script>
    
    <!-- Nice-select, sticky -->
    <script src=".././assets/js/jquery.nice-select.min.js"></script>
    <script src=".././assets/js/jquery.sticky.js"></script>
    <script src=".././assets/js/jquery.magnific-popup.js"></script>

    <!-- contact js -->
    <script src=".././assets/js/contact.js"></script>
    <script src=".././assets/js/jquery.form.js"></script>
    <script src=".././assets/js/jquery.validate.min.js"></script>
    <script src=".././assets/js/mail-script.js"></script>
    <script src=".././assets/js/jquery.ajaxchimp.min.js"></script>
    
    <!-- Jquery Plugins, main Jquery -->	
    <script src=".././assets/js/plugins.js"></script>
    <script src=".././assets/js/main.js"></script>
    <script>
    (function () {
        var hidden = false;
        function hideAdminPreloader() {
            if (hidden) return;
            hidden = true;
            var preloader = document.getElementById('preloader-active');
            if (preloader) {
                preloader.style.opacity = '0';
                preloader.style.pointerEvents = 'none';
                window.setTimeout(function () {
                    preloader.style.display = 'none';
                }, 350);
            }
            if (document.body) document.body.style.overflow = 'visible';
        }
        if (document.readyState === 'complete') {
            window.setTimeout(hideAdminPreloader, 700);
        } else {
            window.addEventListener('load', hideAdminPreloader);
            window.setTimeout(hideAdminPreloader, 2500);
        }
    })();
    </script>
    
</body>
</html>
