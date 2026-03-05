<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List" %>
	<%@ page import="OceanViewPackage.RoomModel" %>
	<%@ page import="OceanViewPackage.RoomController" %>
	<%@ page import="UserPackage.UserModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Room</title>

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
    /* ========================= */
	/* UPDATE ROOM FORM UI */
	/* ========================= */
	
	h2 {
	    text-align: center;
	    margin-top: 40px;
	    margin-bottom: 10px;
	    font-size: 28px;
	    color: #0a3d62;
	}
	
	form {
	    width: 480px;
	    margin: 30px auto 60px auto;
	    background: white;
	    padding: 30px;
	    border-radius: 12px;
	    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
	}
	
	table {
	    width: 100%;
	}
	
	table tr td:first-child {
	    font-weight: 600;
	    padding: 10px 10px 10px 0;
	    color: #333;
	    width: 40%;
	}
	
	table tr td:last-child {
	    padding: 10px 0;
	}
	
	/* Inputs */
	input[type="text"],
	select,
	input[type="file"] {
	    width: 100%;
	    padding: 9px 12px;
	    border-radius: 6px;
	    border: 1px solid #ccc;
	    font-size: 14px;
	    transition: 0.3s;
	}
	
	input[type="text"]:focus,
	select:focus {
	    border-color: #0a3d62;
	    outline: none;
	    box-shadow: 0 0 5px rgba(10, 61, 98, 0.2);
	}
	
	input[readonly] {
	    background: #f1f1f1;
	    cursor: not-allowed;
	}
	
	/* Image Styling */
	img {
	    border-radius: 8px;
	    margin-bottom: 8px;
	    border: 1px solid #ddd;
	}
	
	/* Submit Button */
	input[type="submit"] {
	    width: 100%;
	    padding: 12px;
	    background: #0a3d62;
	    color: white;
	    border: none;
	    border-radius: 8px;
	    font-size: 15px;
	    font-weight: bold;
	    cursor: pointer;
	    margin-top: 15px;
	    transition: 0.3s;
	}
	
	input[type="submit"]:hover {
	    background: #074173;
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

<!-- Update Room Details -->

<%
		String room_no = request.getParameter("room_no");
		
		List<RoomModel> roomdetails = RoomController.getById(room_no);
		
		RoomModel room = null;
		
		if (roomdetails != null && !roomdetails.isEmpty()) {
		    room = roomdetails.get(0);
		}
		
		String room_type = "";
		String room_price = "";
		String room_image = "";
		
		if (room != null) {
		    room_type = room.getRoom_type();
		    room_price = room.getRoom_price();
		    room_image = room.getRoom_image();
		} // existing image path
%>

<h2>Update Room Details</h2>

<form action="UpdateServlet" method="post" enctype="multipart/form-data">
<table border="0">
    <tr>
        <td>Room Number:</td>
        <td>
            <input type="text" id="room_no" name="room_no" 
                   value="<%=room_no%>" readonly>
        </td>
    </tr>

    <tr>
        <td>Room Type:</td>
        <td>
            <select id="room_type" name="room_type" required>
                <option value="">Select Room Type</option>
                <option value="Single Room" <%= "Single Room".equals(room_type) ? "selected" : "" %>>Single Room</option>
                <option value="Double Room" <%= "Double Room".equals(room_type) ? "selected" : "" %>>Double Room</option>
                <option value="Triple Room" <%= "Triple Room".equals(room_type) ? "selected" : "" %>>Triple Room</option>
                <option value="Family Room" <%= "Family Room".equals(room_type) ? "selected" : "" %>>Family Room</option>
            </select>
        </td>
    </tr>

    <tr>
        <td>Room Price (LKR):</td>
        <td>
            <input type="text" id="room_price" name="room_price" 
                   value="<%=room_price%>" required>
        </td>
    </tr>

<!-- ================= DISPLAY CURRENT IMAGE ================= -->
    <tr>
        <td>Current Image:</td>
        <td>
            <% if(room_image != null && !room_image.isEmpty()) { %>

                <!-- UPDATED: Show existing image correctly -->
                <img src="uploads/<%= room_image %>" width="150" height="100"><br>

                <!-- UPDATED: Hidden field to preserve old image -->
                <input type="hidden" name="existing_image" value="<%= room_image %>">

            <% } else { %>
                No Image Available
            <% } %>
        </td>
    </tr>

    <!-- Upload New Image -->
    <tr>
        <td>Change Image:</td>
        <td>
            <input type="file" name="room_image" accept="image/*">
        </td>
    </tr>

    <tr>
        <td colspan="2">
            <input type="submit" value="Update Room">
        </td>
    </tr>
</table>
</form>

</body>
</html>
