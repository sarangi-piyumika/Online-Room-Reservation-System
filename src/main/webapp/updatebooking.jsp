<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="UserPackage.UserModel" %>
<%@ page import="UserPackage.UserModel, java.text.SimpleDateFormat, java.sql.Timestamp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Booking</title>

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

    table {
        margin: 20px auto;
        border-collapse: separate;
        border-spacing: 10px 15px;
    }

    td {
        padding: 5px 10px;
    }

    input[type="text"], input[type="date"], input[type="number"] {
        padding: 6px;
        width: 200px;
    }

    input[type="submit"] {
        padding: 8px 16px;
        background-color: #0a3d62;
        color: white;
        border: none;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #074070;
    }
    /* ========================= */
	/* FORM UI */
	/* ========================= */
	
	h2 {
	    text-align: center;
	    margin-top: 20px;
	    margin-bottom: 10px;
	    font-size: 28px;
	    text-shadow: 0 3px 8px rgba(0,0,0,0.4);
	}
	
	/* Form Container Style */
	form {
	    width: 450px;
	    margin: 30px auto 60px;
	    background: white;
	    padding: 20px 25px;
	    border-radius: 12px;
	    box-shadow: 0 8px 25px rgba(0,0,0,0.15);
	}
	
	/* Table Layout */
	table {
	    width: 100%;
	    border-collapse: collapse;
	}
	
	td {
	    padding: 6px 2px;
	    font-size: 14px;
	}
	
	/* Labels */
	td:first-child {
	    font-weight: 600;
	    color: #333;
	    width: 45%;
	}
	
	/* Inputs */
	input[type="text"],
	input[type="date"],
	input[type="number"] {
	    width: 100%;
	    padding: 6px 8px;
	    border-radius: 6px;
	    border: 1px solid #ccc;
	    font-size: 14px;
	    transition: 0.3s;
	}
	
	input:focus {
	    outline: none;
	    border-color: #0a3d62;
	    box-shadow: 0 0 5px rgba(10, 61, 98, 0.2);
	}
	
	input[readonly] {
	    background: #f1f1f1;
	    cursor: not-allowed;
	}
	
	/* Submit Button */
	input[type="submit"] {
	    width: 100%;
	    padding: 12px;
	    margin-top: 15px;
	    background: #0a3d62;
	    color: white;
	    border: none;
	    border-radius: 8px;
	    font-size: 15px;
	    font-weight: bold;
	    cursor: pointer;
	    transition: 0.3s;
	}
	
	input[type="submit"]:hover {
	    background: #074173;
	}
    
</style>
</head>

<body>

<%
    // Get logged user from session
    UserModel loggedUser = (UserModel) session.getAttribute("user");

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

    // Get existing booking details from request parameters
    String booking_id = request.getParameter("booking_id");
    String user_id = request.getParameter("user_id");
    String room_no = request.getParameter("room_no");
    String room_price = request.getParameter("room_price");
    String checkin_date = request.getParameter("checkin_date");
    String checkout_date = request.getParameter("checkout_date");
    String adults = request.getParameter("adults");
    String children = request.getParameter("children");
    String total_days = request.getParameter("total_days");
    String total_amount = request.getParameter("total_amount");
    String booking_date = request.getParameter("booking_date");
    
    // Debug output to check values
    System.out.println("Room Price from request: " + room_price);
    System.out.println("Total Days: " + total_days);
    System.out.println("Total Amount: " + total_amount);
    
    // ---------------- UPDATED PART ----------------
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd"); 
    String checkinValue = "";
    String checkoutValue = "";
    String bookingDateValue = "";

    // Handle checkin_date
    if (checkin_date != null && !checkin_date.isEmpty()) {
        try {
            if (checkin_date.contains(" ")) { // "2026-02-26 00:00:00.0"
                checkinValue = sdf.format(Timestamp.valueOf(checkin_date));
            } else { // Already "yyyy-MM-dd"
                checkinValue = checkin_date;
            }
        } catch(Exception e) {
            checkinValue = checkin_date; // fallback
        }
    }

    // Handle checkout_date
    if (checkout_date != null && !checkout_date.isEmpty()) {
        try {
            if (checkout_date.contains(" ")) {
                checkoutValue = sdf.format(Timestamp.valueOf(checkout_date));
            } else {
                checkoutValue = checkout_date;
            }
        } catch(Exception e) {
            checkoutValue = checkout_date;
        }
    }

    // Handle booking_date (readonly field)
    if (booking_date != null && !booking_date.isEmpty()) {
        try {
            if (booking_date.contains(" ")) {
                bookingDateValue = sdf.format(Timestamp.valueOf(booking_date));
            } else {
                bookingDateValue = booking_date;
            }
        } catch(Exception e) {
            bookingDateValue = booking_date;
        }
    }
    // ---------------- END OF UPDATED PART ----------------
    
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

<h2>Update Booking</h2>

<form action="UpdateBookingServlet" method="post">
    <table>
        <tr>
            <td>Booking ID:</td>
            <td><input type="text" name="booking_id" value="<%= booking_id %>" readonly></td>
        </tr>
        <tr>
            <td>User ID:</td>
            <td><input type="text" name="user_id" value="<%= userId %>" readonly></td>
        </tr>
        <tr>
            <td>Room No:</td>
            <td><input type="text" name="room_no" value="<%= room_no %>" readonly></td>
        </tr>
        <tr>
            <td>Check-In Date:</td>
            <td><input type="date" name="checkin_date" id="checkin_date" value="<%= checkinValue %>" required></td>
        </tr>
        <tr>
            <td>Check-Out Date:</td>
            <td><input type="date" name="checkout_date" id="checkout_date" value="<%= checkoutValue %>" required></td>
        </tr>
        <tr>
            <td>No. of Adults:</td>
            <td><input type="number" name="adults" value="<%= adults %>" required></td>
        </tr>
        <tr>
            <td>No. of Children:</td>
            <td><input type="number" name="children" value="<%= children %>" required></td>
        </tr>
        <tr>
            <td>Total Days:</td>
            <td><input type="text" name="total_days" id="total_days" value="<%= total_days %>" readonly required></td>
        </tr>
        <tr>
            <td>Total Amount (LKR):</td>
            <td><input type="text" name="total_amount" id="total_amount" value="<%= total_amount %>" readonly required></td>
        </tr>
        <tr>
            <td>Booking Date:</td>
            <td><input type="date" name="booking_date" value="<%= bookingDateValue %>" readonly required></td>
        </tr>
        <tr>
            <td colspan="2"><input type="submit" value="Update"></td>
        </tr>
    </table>
</form>

<script>
const checkIn = document.getElementById("checkin_date");
const checkOut = document.getElementById("checkout_date");
const totalDaysField = document.getElementById("total_days");
const totalAmountField = document.getElementById("total_amount");

// Get room price from server and ensure it's a valid number
let roomPrice = parseFloat("<%= room_price != null ? room_price : "0" %>");

// If roomPrice is NaN or 0, try to extract from total_amount and total_days
if (isNaN(roomPrice) || roomPrice === 0) {
    const totalDays = parseFloat("<%= total_days != null ? total_days : "0" %>");
    const totalAmt = parseFloat("<%= total_amount != null ? total_amount : "0" %>");
    
    if (totalDays > 0 && totalAmt > 0) {
        roomPrice = totalAmt / totalDays;
    }
}

console.log("Room Price for calculation: " + roomPrice);

function calculateBooking() {
    if (checkIn.value && checkOut.value) {
        const startDate = new Date(checkIn.value);
        const endDate = new Date(checkOut.value);
        const timeDiff = endDate - startDate;
        const dayDiff = timeDiff / (1000 * 60 * 60 * 24);
        
        if (dayDiff > 0) {
            totalDaysField.value = dayDiff;
            
            // Calculate total amount
            if (!isNaN(roomPrice) && roomPrice > 0) {
                totalAmountField.value = dayDiff * roomPrice;
            } else {
                totalAmountField.value = "0";
                console.error("Invalid room price: " + roomPrice);
            }
        } else {
            totalDaysField.value = "";
            totalAmountField.value = "";
            alert("Check-Out date must be after Check-In date");
        }
    }
}

// Also calculate on page load to ensure consistency
window.addEventListener("load", function() {
    calculateBooking();
});

checkIn.addEventListener("change", calculateBooking);
checkOut.addEventListener("change", calculateBooking);
</script>

</body>
</html>