<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet"
	href="https://https://cdn.jsdelivr.net/npm/swiper/swiper-bundle.min.css">
	
<style>
@import
	url('https://fonts.googleapis.com/css2?family=Poppins%3Awght%40400%3B500%3B600&display=swap')
	;

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Poppins', sans-serief;
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
	background-color: #f4f4f4;
}

.swiper {
	width: 100%;
}

.swiper-wrapper {
	width: 100%;
	height: 35em;
	display: flex;
	align-items: center;
}

.card {
	width: 20em;
	height: 95%;
	background: #fff;
	border-radius: 2em;
	box-shadow: 0 0 2em rgba(0, 0, 0, .2);
	padding: 2em 1em;
	display: flex;
	align-items: center;
	flex-direction: column;
	margin: 0 2em;

}

.swiper-slide:not(.swiper-slide-active ){
	filter: blur(1px);
}

.card_image {
	width: 10em;
	height: 10em;
	border-radius: 50%;
	border: 5px solid #9176ff;
	padding: 3px;
	margin-bottom: 2em;
}

.card_image img {
	width: 100%;
	height: 100%;
	border-radius: 50%;
	object-fit: cover;
}

.card_content {
	display: flex;
	align-items: center;
	flex-direction: column;
}

.card_title {
	font-size: 1.5em;
	font-weight: 500;
	position: relative;
	top: .2em;
}

.card_name {
	color: #9176ff;
}

.card_text {
	text-align: center;
	font-size: 1.1em;
	margin: 1em 0;
	text-align:justify;
}

.card_btn {
	background-color: #9176ff;
	color: #fff;
	font-size: 1rem;
	text-transform: uppercase;
	font-weight: 500;
	border: none;
	padding: .5em;
	border-radius: .5em;
	margin-top: .5em;
	cursor: pointer;
}
</style>


<link rel="stylesheet" href="assets/css/fontawesome-all.min.css">
</head>
<body>
	<section class="swiper mySwiper">
	<div class="swiper-wrapper">
		<div class="card swiper-slider">
			<div class="card_image">
				<img src="images/Annu.jpg">
			</div>
			<div class="card_content">
				<span class="card_title">Annu Kumari</span> 
				<span class="card_title"><i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
										class="fas fa-star"></i> <i class="fas fa-star"></i> <i
										class="fas fa-star"></i></span>
				<p class="card_text">
					The Java FullStack course provided a solid foundation in both front-end and back-end technologies. The instructors were experts in the field and were genuinely interested in the success of each student.</p>
					<button class="card_btn">Read More</button>
			</div>
		</div>
		
		<div class="card swiper-slider">
			<div class="card_image">
				<img src="images/Rishu.jpg">
			</div>
			<div class="card_content">
				<span class="card_title">Rishu Raj</span> 
				<span class="card_title"><i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
										class="fas fa-star"></i> <i class="fas fa-star"></i> <i
										class="fas fa-star"></i></span>
				<p class="card_text">
					I had a great experience at OnlineEdu. The faculty is knowledgeable, supportive, and always ready to help. The curriculum is well-structured and aligned with current industry standards. Facilities and learning resources are up-to-date and accessible.</p>
					<button class="card_btn">Read More</button>
			</div>
		</div>
		
		<div class="card swiper-slider">
			<div class="card_image">
				<img src="images/Abhi.jpg">
			</div>
			<div class="card_content">
				<span class="card_title">Abhi Raj</span> 
				<span class="card_title"><i class="fas fa-star"></i> <i class="fas fa-star"></i> <i
										class="fas fa-star"></i> <i class="fas fa-star"></i> <i
										class="fas fa-star"></i></span>
				<p class="card_text">
					<p>My experience at this institute has been very positive. The instructors are experienced and explain concepts clearly, making learning enjoyable and effective. The course material is well-organized and relevant to current industry needs.</p>
					<button class="card_btn">Read More</button>
			</div>
		</div>


	</div>
	</section>

	<script
		scr="https://https://cdn.jsdelivr.net/npm/swiper/swiper-bundle.min.js"></script>
	<script>
var swiper=new Swiper(".mySwiper",{
		loop:true,
		autoplay:true,
		autoplayTimeout : 1000, 
		autoplayHoverPause:true,
		effect:"coverflow",
		grabCursor:true,
		slidesPerView:"auto",
		coverflowEffect:{
			rotate:0,
			stretch:0,
			depth:300,
			modifier:1,
			slideShadows:false,
		},
		pagination:{
			el:".swiper-pagination",
		},
});
</script>
<script src="./assets/js/main.js"></script>
</body>
</html>