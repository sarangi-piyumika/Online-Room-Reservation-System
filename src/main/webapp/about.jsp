<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="UserPackage.UserModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About Us</title>

	<style>
	    body {
	        margin: 0;
	        font-family: Arial, sans-serif;
	    }

	/* NAVBAR */
	    .navbar {
	        background: #0a3d62;
	        padding: 15px 40px;
	        display: flex;
	        justify-content: space-between;
	        align-items: center;
	    }
	
	    .logo {
	        color: white;
	        font-size: 22px;
	        font-weight: bold;
	    }
	
	    .nav-links a {
	        color: white;
	        text-decoration: none;
	        margin: 0 15px;
	        font-size: 15px;
	    }
	
	    .nav-links a:hover {
	        text-decoration: underline;
	    }
	
	    .auth-buttons {
	        display: flex;
	        align-items: center;
	    }
	
	    .auth-buttons a {
	        padding: 8px 14px;
	        margin-left: 10px;
	    }
	
	    .login {
	        background: transparent;
	        border: 1px solid white;
	        color: white;
	    }
	
	    .register {
	        background: #fbc531;
	        color: black;
	        font-weight: bold;
	    }
	
		/* ===== FIXED: Perfect Round Profile Button ===== */
		.profile-circle {
		    width: 10px;
		    height: 15px;
		    border-radius: 50%;          /* Makes it round */
		    border: 2px solid white;     /* Only border */
		    background: transparent;     /* No background */
		    color: white;                /* White letter */
		    display: inline-flex;        /* Prevent stretching */
		    align-items: center;
		    justify-content: center;
		    font-weight: bold;
		    font-size: 16px;
		    text-decoration: none;
		    margin-left: 10px;
		    padding: 0;                  /* VERY IMPORTANT */
		}
		
	    .profile-circle:hover {
	        opacity: 0.9;
	    }
	
	    /* PAGE TITLE */
	    .page-title {
	        text-align: center;
	        padding: 20px 20px 20px;
	        background-color: #ffffff;
	    }
	
	    .page-title h1 {
	        font-size: 40px;
	        color: #0a3d62;
	        margin-bottom: 5px;
	    }
	
	    .page-title p {
	        font-size: 17px;
	        color: #555;
	    }
	
	    /* ABOUT SECTION */
	    .about {
	        display: flex;
	        align-items: center;
	        justify-content: space-between;
	        padding: 40px 80px;
	        gap: 50px;
	        background-color: #f8f9fa;
	    }
	
	    .about img {
	        width: 55%;
	        border-radius: 15px;
	        box-shadow: 0 10px 25px rgba(0,0,0,0.15);
	    }
	
	    .about-text {
	        width: 45%;
	    }
	
	    .about-text h2 {
	        font-size: 34px;
	        color: #1f2933;
	        margin-bottom: 10px;
	    }
	
	    .about-text p {
	        font-size: 17px;
	        line-height: 1.8;
	        color: #555;
	        margin-bottom: 15px;
	    }
	
	    /* RESPONSIVE */
	    @media (max-width: 900px) {
	        .about {
	            flex-direction: column;
	            padding: 30px 20px;
	        }
	
	        .about img,
	        .about-text {
	            width: 100%;
	        }
	
	        .page-title h1 {
	            font-size: 34px;
	        }
	    }
	</style>

</head>
<body>

	<%
	    // ===== SESSION CHECK =====
	    UserModel loggedUser = (UserModel) session.getAttribute("user");
	
	    // ===== UPDATED: Extract First Letter Safely =====
	    String firstLetter = "";
	    if (loggedUser != null && loggedUser.getName() != null && !loggedUser.getName().isEmpty()) {
	        firstLetter = loggedUser.getName().substring(0, 1).toUpperCase();
	    }
	%>
	
	<!-- NAVBAR -->
	<div class="navbar">
	
	    <div class="logo"><i>Ocean View Hotel</i></div>
	
	    <div class="nav-links">
	        <a href="Home.jsp">Home</a>
	        <a href="about.jsp">About Us</a>
	        <a href="services.jsp">Services</a>
	
	        <!-- Show Rooms only if logged in -->
	        <% if (loggedUser != null) { %>
	            <a href="RoomsGetAll">Rooms</a>
	            <a href="GetAllBookingServlet">Booking</a>
	        <% } %>
	
	        <a href="contact.jsp">Contact Us</a>
	        <a href="help.jsp">Help</a>
	    </div>
	
	    <div class="auth-buttons">
	
	        <% if (loggedUser == null) { %>
	
	            <!-- If NOT logged in -->
	            <a href="login.jsp" class="login">Login</a>
	            <a href="Register.jsp" class="register">Register</a>
	
	        <% } else { %>
	
	            <!-- ===== UPDATED: Show Profile Circle Instead of Full Name ===== -->
	            <a href="profile.jsp"
	               class="profile-circle"
	               title="<%= loggedUser.getName() %>">  <!-- Shows full name on hover -->
	               
	                <%= firstLetter %>
	
	            </a>
	
	            <a href="LogoutServlet" class="register">Logout</a>
	
	        <% } %>
	
	    </div>
	</div>
	
	<!-- PAGE TITLE -->
	<div class="page-title">
	    <h1>About Us</h1>
	    <p>Where luxury meets the beauty of the ocean</p>
	</div>
	
	<!-- ABOUT SECTION -->
	<section class="about">
	    <img src="images/hotel-bg.jpg" alt="Ocean View Hotel">
	
	    <div class="about-text">
	        <h2>Ocean View Hotel</h2>
	        <p>
	            Located along the stunning coastline of Galle, Ocean View Hotel is a
	            sought-after beachside retreat offering breathtaking ocean views and
	            exceptional hospitality.
	        </p>
	        <p>
	            Designed for comfort and elegance, our hotel features beautifully
	            furnished rooms, exquisite dining experiences, and premium leisure
	            facilities, creating the perfect setting for relaxation and escape.
	        </p>
	        <p>
	            Whether you are seeking a peaceful getaway or an unforgettable seaside
	            adventure, Ocean View Hotel promises a stay filled with warmth,
	            tranquility, and lasting memories.
	        </p>
	    </div>
	</section>

</body>
</html>