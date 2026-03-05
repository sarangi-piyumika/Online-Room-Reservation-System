<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="UserPackage.UserModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Booking</title>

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
	    border-radius: 50%;
	    border: 2px solid white;
	    background: transparent;
	    color: white;
	    display: inline-flex;
	    align-items: center;
	    justify-content: center;
	    font-weight: bold;
	    font-size: 16px;
	    text-decoration: none;
	    margin-left: 10px;
	    padding: 0;
	}
	
    .profile-circle:hover {
        opacity: 0.9;
    }
    /* TITLE */
	.form-title {
	    text-align: center;
	    margin-top: 40px;
	    color: #0a3d62;
	}
	
	/* FORM CONTAINER */
	.form-container {
	    width: 55%;
	    max-width: 850px;
	    margin: 30px auto 60px;
	    background: white;
	    padding: 35px;
	    border-radius: 12px;
	    box-shadow: 0 5px 20px rgba(0,0,0,0.08);
	}
	
	/* GRID FORM */
	.booking-form {
	    display: grid;
	    grid-template-columns: 1fr 1fr;
	    gap: 25px;
	}
	
	/* FORM SIDES */
	.form-left,
	.form-right {
	    display: flex;
	    flex-direction: column;
	    gap: 20px;
	}
	
	/* FORM GROUP */
	.form-group {
	    display: flex;
	    flex-direction: column;
	}
	
	.form-group label {
	    margin-bottom: 6px;
	    font-size: 14px;
	    font-weight: 600;
	    color: #333;
	}
	
	.form-group input {
	    padding: 10px 12px;
	    border-radius: 6px;
	    border: 1px solid #ccc;
	    font-size: 14px;
	}
	
	.form-group input:focus {
	    outline: none;
	    border-color: #0a3d62;
	    box-shadow: 0 0 5px rgba(10, 61, 98, 0.2);
	}
	
	/* SUBMIT BUTTON */
	.form-submit {
	    grid-column: span 2;
	    text-align: center;
	    margin-top: 20px;
	}
	
	.form-submit input {
	    background: #0a3d62;
	    color: white;
	    padding: 12px 40px;
	    border: none;
	    border-radius: 25px;
	    font-size: 15px;
	    cursor: pointer;
	    transition: 0.3s;
	}
	
	.form-submit input:hover {
	    background: #07406a;
	}

</style>
</head>

<body>

<%
    // Get logged user from session
    UserModel loggedUser = (UserModel) session.getAttribute("user");

    // Get room number from URL
    String roomNo = request.getParameter("room_no");
    String roomPrice = request.getParameter("room_price");

    // Safety check
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = loggedUser.getId();

    // Extract first letter safely
    String firstLetter = "";
    if (loggedUser.getName() != null && !loggedUser.getName().isEmpty()) {
        firstLetter = loggedUser.getName().substring(0, 1).toUpperCase();
    }
    java.time.LocalDate today = java.time.LocalDate.now();
%>

<!-- NAVBAR -->
<div class="navbar">

    <div class="logo"><i>Ocean View Hotel</i></div>

    <div class="nav-links">
        <a href="Home.jsp">Home</a>
        <a href="about.jsp">About Us</a>
        <a href="services.jsp">Services</a>

        <% if (loggedUser != null) { %>
            <a href="RoomsGetAll">Rooms</a>
            <a href="GetAllBookingServlet">Booking</a>
        <% } %>

        <a href="contact.jsp">Contact Us</a>
        <a href="help.jsp">Help</a>
    </div>

    <div class="auth-buttons">

            <a href="profile.jsp"
               class="profile-circle"
               title="<%= loggedUser.getName() %>">
                <%= firstLetter %>
            </a>

            <a href="LogoutServlet" class="register">Logout</a>

    </div>
</div>

<h2 class="form-title">Booking Details</h2>

<div class="form-container">
<form action="InsertBookingServlet" method="post" class="booking-form">

    <!-- LEFT SIDE -->
    <div class="form-left">

        <div class="form-group">
            <label>User ID</label>
            <input type="text" name="user_id"
                   value="<%= userId %>" readonly>
        </div>

        <div class="form-group">
            <label>Room No</label>
            <input type="text" name="room_no"
                   value="<%= roomNo %>" readonly>
        </div>

        <div class="form-group">
            <label>Check-In Date</label>
            <input type="date" name="checkin_date" id="checkin_date" required>
        </div>

        <div class="form-group">
            <label>Check-Out Date</label>
            <input type="date" name="checkout_date" id="checkout_date" required>
        </div>

        <div class="form-group">
            <label>Booking Date</label>
            <input type="date" name="booking_date"
                   value="<%= today %>" readonly required>
        </div>

    </div>

    <!-- RIGHT SIDE -->
    <div class="form-right">

        <div class="form-group">
            <label>No. of Adults</label>
            <input type="text" name="adults" required>
        </div>

        <div class="form-group">
            <label>No. of Children</label>
            <input type="text" name="children" required>
        </div>

        <div class="form-group">
            <label>Total Days</label>
            <input type="text" name="total_days"
                   id="total_days" readonly required>
        </div>

        <div class="form-group">
            <label>Total Amount (LKR)</label>
            <input type="text" name="total_amount"
                   id="total_amount" readonly required>
        </div>

    </div>

    <!-- SUBMIT BUTTON -->
    <div class="form-submit">
        <input type="submit" value="Confirm Booking">
    </div>

</form>
</div>

<script>
const checkIn = document.getElementById("checkin_date");
const checkOut = document.getElementById("checkout_date");
const totalDaysField = document.getElementById("total_days");
const totalAmountField = document.getElementById("total_amount");

// Get room price from JSP
const roomPrice = <%= roomPrice != null ? roomPrice : 0 %>;

function calculateBooking() {
    if (checkIn.value && checkOut.value) {

        const startDate = new Date(checkIn.value);
        const endDate = new Date(checkOut.value);

        const timeDiff = endDate - startDate;
        const dayDiff = timeDiff / (1000 * 60 * 60 * 24);

        if (dayDiff > 0) {
            totalDaysField.value = dayDiff;

            // 🔥 Auto calculate total amount with LKR prefix
            totalAmountField.value = dayDiff * roomPrice;
        } else {
            totalDaysField.value = "";
            totalAmountField.value = "";
            alert("Check-Out date must be after Check-In date");
        }
    }
}

checkIn.addEventListener("change", calculateBooking);
checkOut.addEventListener("change", calculateBooking);
</script>

</body>
</html>