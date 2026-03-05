<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="UserPackage.UserModel" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    // ===== FIXED / UPDATED =====
    UserModel user = (UserModel) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return; // Stop further execution
    }

    // Make it available for JSTL
    request.setAttribute("user", user);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile</title>

<style>
/* ===== SAME CSS (unchanged) ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, Helvetica, sans-serif;
}

body {
    background-image: url("images/login-bg.jpg");
	background-size: cover;
	background-position: center;
	background-repeat: no-repeat;
	background-attachment: fixed;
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
	
	.profile-name {
	    text-align: center;
	    margin: 40px 0 20px;
	}
	
	.profile-name h2 {
	    font-size: 28px;
	    color: #111827;
	}
	
	.profile-container {
	    display: flex;
	    justify-content: center;
	}
	
	.profile-card {
	    background-color: #ffffff;
	    width: 600px;
	    padding: 30px 40px;
	    border-radius: 12px;
	    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
	}
	
	.profile-details {
	    display: flex;
	    flex-direction: column;
	    gap: 12px;      
	}
	
	.profile-details span {
	    font-weight: bold;
	    color: #111827;
	    display: inline-block;
	    width: 120px; /* all names take same width */
	}
	
	.profile-row {
	    display: grid;
	    grid-template-columns: 180px 1fr; /* fixed width for label */
	    align-items: center;
	    padding: 8px 0;
	    border-bottom: 1px solid #f0f0f0;
	}
	
	.profile-row .label {
	    font-weight: 600;
	    color: #6b7280;   /* slightly grey for label */
	    text-align: left;  /* push labels right */
	    padding-right: 15px;
	}
	
	.profile-row .value {
	    font-weight: 500;
	    color: #111827;   /* value in dark color */
	}
	
	.profile-actions {
	    margin-top: 30px;
	    display: flex;
	    justify-content: space-between;
	}
	
	.profile-actions button {
	    padding: 10px 25px;
	    border: none;
	    border-radius: 6px;
	    font-size: 14px;
	    cursor: pointer;
	}
	
	.update-btn {
	    background-color: #2563eb;
	    color: white;
	}
	
	.delete-btn {
	    background-color: #dc2626;
	    color: white;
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
<!-- User Name -->
<div class="profile-name">
    <h2>${user.name} - ${user.role}</h2>
</div>

<div class="profile-container">
    <div class="profile-card">

        <div class="profile-details">

		    <div class="profile-row">
		        <div class="label">User ID:</div>
		        <div class="value">${user.id}</div>
		    </div>
		
		    <div class="profile-row">
		        <div class="label">Email:</div>
		        <div class="value">${user.email}</div>
		    </div>
		
		    <div class="profile-row">
		        <div class="label">Contact Number:</div>
		        <div class="value">${user.phone}</div>
		    </div>
		
		    <div class="profile-row">
		        <div class="label">Address:</div>
		        <div class="value">${user.address}</div>
		    </div>
		
		    <div class="profile-row">
		        <div class="label">NIC Number:</div>
		        <div class="value">${user.nic}</div>
		    </div>
		
		    <div class="profile-row">
		        <div class="label">User Role:</div>
		        <div class="value">${user.role}</div>
		    </div>
		
		</div>
		
        <div class="profile-actions">

            <!-- ===== FIXED / UPDATED ===== -->
            <a href="updateprofile.jsp?id=${user.id}">
                <button class="update-btn">Update Profile</button>
            </a>

            <form action="AccountDeleteServlet" method="post">
                <input type="hidden" name="id" value="${user.id}">
                <button type="submit" class="delete-btn">
                    Delete Account
                </button>
            </form>

        </div>

    </div>
</div>

</body>
</html>
