<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="UserPackage.UserModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Services</title>
	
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
    
	    /* Services */
	    
		.services {
		    padding: 20px 60px; /* reduce top padding from 80px to 40px */
		    background-color: #f8f9fa;
		}
			
		.services h2 {
		    text-align: center;
		    font-size: 36px;
		    margin-bottom: 20px;
		    color: #1f2933;
		}
		
		.services-grid {
		    display: grid;
		    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
		    gap: 30px;
		}
		
		.service-card {
		    background: #ffffff;
		    border-radius: 14px;
		    overflow: hidden;
		    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12);
		    transition: transform 0.3s ease, box-shadow 0.3s ease;
		}
		
		.service-card:hover {
		    transform: translateY(-8px);
		    box-shadow: 0 16px 35px rgba(0, 0, 0, 0.18);
		}
		
		.service-card img {
		    width: 100%;
		    height: 180px;
		    object-fit: cover;
		}
		
		.service-card h3 {
		    font-size: 22px;
		    margin: 20px 20px 10px;
		    color: #2c2c2c;
		}
		
		.service-card p {
		    font-size: 15px;
		    line-height: 1.6;
		    margin: 0 20px 25px;
		    color: #555;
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

<section class="services">
    <h2>Our Services</h2>

    <div class="services-grid">

        <div class="service-card">
            <img src="images/services/roomservice.jpg" alt="24/7 Service">
            <h3>24/7 Service</h3>
            <p>Our dedicated staff is available around the clock to ensure your comfort and convenience at any time.</p>
        </div>

         <div class="service-card">
            <img src="images/services/restaurant.jpg" alt="Restaurant">
            <h3>Restaurant</h3>
            <p>Savor expertly prepared dishes made with fresh ingredients in a warm and elegant dining atmosphere.</p>
        </div>

        <div class="service-card">
            <img src="images/services/bar.jpg" alt="Bar">
            <h3>Bar</h3>
            <p>Unwind with signature cocktails, fine wines, and refreshing beverages in a stylish bar setting.</p>
        </div>

        <div class="service-card">
            <img src="images/services/buffet.png" alt="Buffet">
            <h3>Buffet</h3>
            <p>Experience a rich buffet selection featuring local and international dishes prepared with care.</p>
        </div>

		<div class="service-card">
		    <img src="images/services/library.jpg" alt="Library Service">
		    <h3>Library</h3>
		    <p>
		        Unwind with a good book in our peaceful library, thoughtfully designed for quiet reading and relaxation in a calm atmosphere.
		    </p>
		</div>

        <div class="service-card">
            <img src="images/services/pool.jpg" alt="Swimming Pool">
            <h3>Swimming Pool</h3>
            <p>Relax in our spacious swimming pool while enjoying breathtaking views of the sea, creating a serene and unforgettable experience.</p>
        </div>

        <div class="service-card">
            <img src="images/services/gym.jpg" alt="Gym">
            <h3>Gym</h3>
            <p>Maintain your fitness routine with our modern gym equipped with essential workout facilities.</p>
        </div>

        <div class="service-card">
            <img src="images/services/gaming.jpg" alt="Entertainment Area">
            <h3>Entertainment Area</h3>
            <p>Enjoy leisure time with games, music, and activities designed for relaxation and fun.</p>
        </div>

    </div>
</section>

	

</body>
</html>