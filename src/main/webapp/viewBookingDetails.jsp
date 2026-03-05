<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*, BookingPackage.BookingModel" %>
<%@ page import="java.util.*, BookingPackage.BookingModel, UserPackage.UserModel" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking Details</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
	body {
	    margin: 0;
	    font-family: Arial, sans-serif;
	    background-color: #f4f4f4;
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

	.container{
	    width: 650px;
	    margin: 50px auto;
	    background: white;
	    padding: 25px;
	    border-radius: 8px;
	    box-shadow: 0px 0px 10px #ccc;
	}
	
    h2 {
        text-align: center;
        color: #0a3d62;
        margin-bottom: 25px;
    }
	
	table{
	    width: 100%;
	    border-collapse: collapse;
	}
	
	td{
	    padding: 10px;
	    border-bottom: 1px solid #ddd;
	}
	
	.label{
	    font-weight: bold;
	    width: 45%;
	}
	
	.back-link {
        display: inline-block;
        text-decoration: none;
        background: #0a3d62;
        color: white;
        padding: 8px 16px;
        border-radius: 5px;
        margin-top: 10px;
    }

    .back-link:hover {
        background: #062b44;
    }
    
    .print-btn {
        background: #0a3d62;
        color: white;
        padding: 10px 20px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
        margin-top: 20px;
    }
    
    .print-btn:hover {
        background: #062b44;
    }

    /* Responsive for mobile */
	@media print {
	    .navbar, .back-link, .print-btn {
	        display: none;
	    }
	    body {
	        background: white;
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

<div class="container">

<h2 align="center">Booking Details</h2>

<%
@SuppressWarnings("unchecked")
List<BookingModel> bookingDetails = (List<BookingModel>) request.getAttribute("bookingDetails");

if(bookingDetails != null && !bookingDetails.isEmpty()) {
    for(BookingModel b : bookingDetails) {
%>

<table>
<tr>
<td class="label">Booking ID</td>
<td><%= b.getBooking_id() %></td>
</tr>

<tr>
<td class="label">Guest ID</td>
<td><%= b.getUser_id() %></td>
</tr>

<tr>
<td class="label">Guest Name</td>
<td><%= b.getGuest_name() %></td>
</tr>

<tr>
<td class="label">Guest Address</td>
<td><%= b.getGuest_address() %></td>
</tr>

<tr>
<td class="label">Guest Contact</td>
<td><%= b.getGuest_contact() %></td>
</tr>

<tr>
<td class="label">Room No</td>
<td><%= b.getRoom_no() %></td>
</tr>

<tr>
<td class="label">Room Type</td>
<td><%= b.getRoom_type() %></td>
</tr>

<tr>
<td class="label">Check-in Date</td>
<td><%= b.getCheckin_date() %></td>
</tr>

<tr>
<td class="label">Check-out Date</td>
<td><%= b.getCheckout_date() %></td>
</tr>

<tr>
<td class="label">Adults</td>
<td><%= b.getAdults() %></td>
</tr>

<tr>
<td class="label">Children</td>
<td><%= b.getChildren() %></td>
</tr>

<tr>
<td class="label">Total Days</td>
<td><%= b.getTotal_days() %></td>
</tr>

<tr>
<td class="label">Booking Date</td>
<td><%= b.getBooking_date() %></td>
</tr>

<tr>
<td class="label">Total Amount (LKR)</td>
<td><%= b.getTotal_amount() %></td>
</tr>
</table>

<br>

<%
    } // end for
} else {
%>
    <p style="text-align: center; color: #666; font-size: 18px; padding: 30px;">
        <i class="fa-solid fa-circle-exclamation" style="font-size: 48px; color: #fbc531; margin-bottom: 15px; display: block;"></i>
        No booking details found!
    </p>
<%
}
%>

<div style="text-align: center; margin-top: 20px;">
    <button onclick="window.print()" class="print-btn">
        <i class="fa-solid fa-print"></i> Print
    </button>
    
    <a href="GetAllBookingServlet" class="back-link" style="margin-left: 10px;">
        <i class="fa-solid fa-arrow-left"></i> Back to Bookings
    </a>
</div>

</div>

</body>
</html>