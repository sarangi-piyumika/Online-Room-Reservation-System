<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="UserPackage.UserModel" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Guidelines</title>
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
        .container {
            width: 80%;
            margin: 30px auto;
            background-color: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        h1, h2 {
            color: #333;
        }
        ul {
            margin: 10px 0 20px 20px;
        }
        li {
            margin-bottom: 10px;
            line-height: 1.6;
        }
        .section {
            margin-bottom: 25px;
        }
        a {
            color: #007bff;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
        .note {
            background-color: #e7f3fe;
            border-left: 4px solid #2196F3;
            padding: 10px 15px;
            margin-top: 10px;
            border-radius: 4px;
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
               title="<%= loggedUser.getName() %>"> 
               
                <%= firstLetter %>

            </a>

            <a href="LogoutServlet" class="register">Logout</a>

        <% } %>

    </div>
</div>

    <div class="container">
        <h1>User Guidelines</h1>
        <p>Welcome to the Reservation System! This guide will help new staff members understand how to use the system efficiently.</p>

        <div class="section">
            <h2>1. Logging In</h2>
            <ul>
                <li>Use your staff username and password to log in at the <a href="login.jsp">Login Page</a>.</li>
                <li>Ensure your credentials are kept confidential.</li>
            </ul>
        </div>

        <div class="section">
            <h2>2. Managing Bookings</h2>
            <ul>
                <li>Navigate to the <a href="BookingDetails.jsp">Booking Details</a> page to view all current bookings.</li>
                <li>Click on a Booking ID to view detailed information about that reservation.</li>
                <li>Use the "Add Booking" button to create a new reservation for guests.</li>
                <li>To modify a booking, select the booking and click "Update".</li>
                <li>To cancel a booking, select it and click "Delete".</li>
            </ul>
        </div>

        <div class="section">
            <h2>3. Managing Rooms</h2>
            <ul>
                <li>Go to the Room page to view available rooms.</li>
                <li>Add, update, or delete rooms using the respective buttons.</li>
                <li>Ensure you upload accurate images and details when adding new entries.</li>
            </ul>
        </div>

        <div class="section">
            <h2>4. Billing and Reports</h2>
            <ul>
                <li>Access the Billing section to generate bills for completed bookings.</li>
                <li>Reports can be generated from the Reports page to track daily, weekly, or monthly reservations.</li>
            </ul>
        </div>

        <div class="section">
            <h2>5. Logging Out</h2>
            <ul>
                <li>Always log out after finishing your work using the "Logout" button in the top navigation bar.</li>
            </ul>
        </div>

    </div>
</body>
</html>