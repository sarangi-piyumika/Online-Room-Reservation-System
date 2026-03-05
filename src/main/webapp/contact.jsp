<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="UserPackage.UserModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us</title>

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
	
	    /* HERO SECTION */
	    .hero {
	        height: 45vh;
	        background: url("images/contact-bg.jpg") center/cover no-repeat;
	        display: flex;
	        flex-direction: column;
	        align-items: center;
	        justify-content: center;
	        color: white;
	        text-align: center;
	        text-shadow: 1px 2px 6px rgba(0,0,0,0.7);
	    }
	
	    .hero h1 {
	        font-size: 48px;
	        margin-bottom: 10px;
	    }
	
	    .hero p {
	        font-size: 18px;
	        background: rgba(0,0,0,0.4);
	        padding: 8px 15px;
	        border-radius: 8px;
	    }
	
	    /* CONTACT CARDS SECTION */
	    .contact-cards {
	        display: flex;
	        justify-content: center;
	        align-items: stretch;
	        gap: 30px;
	        padding: 30px 80px 60px;
	        background-color: #f8f9fa;
	        flex-wrap: wrap;
	    }
	
	    .contact-card {
	        background: #ffffff;
	        flex: 1 1 250px;
	        padding: 30px 20px;
	        border-radius: 14px;
	        box-shadow: 0 10px 25px rgba(0,0,0,0.12);
	        text-align: center;
	        transition: transform 0.3s ease, box-shadow 0.3s ease;
	    }
	
	    .contact-card h3 {
	        font-size: 22px;
	        margin-bottom: 15px;
	        color: #2c2c2c;
	    }
	
	    .contact-card p {
	        font-size: 16px;
	        line-height: 1.6;
	        color: #555;
	    }
	
	    /* Vertical separator */
	    .separator {
	        width: 2px;
	        background-color: #ddd;
	        margin: 0 20px;
	    }
	
	    /* Responsive */
	    @media (max-width: 900px) {
	        .contact-cards {
	            flex-direction: column;
	            align-items: center;
	        }
	
	        .separator {
	            display: none;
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
	
	<!-- HERO SECTION -->
	<div class="hero">
	    <h1>Contact Us</h1>
	    <p>We’re here to make your stay unforgettable </p>
	</div>
	
	<!-- CONTACT CARDS SECTION -->
	<section class="contact-cards">
	    <!-- Visit Us -->
	    <div class="contact-card">
	        <h3> Visit Us</h3>
	        <p>Ocean View Hotel<br>
	        Beach Road, Galle, Sri Lanka</p>
	    </div>
	
	    <div class="separator"></div>
	
	    <!-- Contact Numbers -->
	    <div class="contact-card">
	        <h3> Contact Numbers</h3>
	        <p>+94 91 123 4567 <br>
	        +94 71 234 5678 <br>
	        +94 77 345 6789 </p>
	    </div>
	
	    <div class="separator"></div>
	
	    <!-- Email -->
	    <div class="contact-card">
	        <h3> Email</h3>
	        <p>info@oceanviewhotel.com<br>
	        reservations@oceanviewhotel.com</p>
	    </div>
	</section>

</body>
</html>