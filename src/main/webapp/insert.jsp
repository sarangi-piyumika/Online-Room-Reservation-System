<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@ page import="UserPackage.UserModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Room</title>

<style>

		body {
		    margin: 0;
		    font-family: Arial, sans-serif;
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

    .form-container {
        background: white;
        padding: 40px;
        border-radius: 12px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        width: 400px;
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #0a3d62;
    }

    label {
        font-weight: bold;
        font-size: 14px;
    }

    select, input[type="text"], input[type="file"] {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        margin-bottom: 15px;
        border-radius: 6px;
        border: 1px solid #ccc;
    }

    .submit-btn {
        width: 100%;
        padding: 10px;
        background: #0a3d62;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 15px;
        cursor: pointer;
    }

    .submit-btn:hover {
        background: #38bdf8;
    }
    
    .page-content {
    display: flex;
    justify-content: center;
    align-items: center;
    height: calc(100vh - 80px); /* subtract navbar height */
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
<div class="page-content">
<div class="form-container">

<h2>Add New Room</h2>

<!-- ✅ UPDATED: enctype added for image upload -->
<form action="InsertServlet" method="post" enctype="multipart/form-data">

    <label>Room Type:</label>
    <select name="room_type" required>
        <option value="">Select Room Type</option>
        <option value="Single Room">Single Room</option>
        <option value="Double Room">Double Room</option>
        <option value="Triple Room">Triple Room</option>
        <option value="Family Room">Family Room</option>
    </select>

    <label>Room Price (LKR):</label>
    <input type="text" name="room_price" required>

    <!-- ✅ NEW: Image Upload Field -->
    <label>Room Image:</label>
    <input type="file" name="room_image" accept="image/*" required>

    <button type="submit" class="submit-btn">Add Room</button>

</form>

</div>
</div>

</body>
</html>
