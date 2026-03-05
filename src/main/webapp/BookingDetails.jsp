<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="UserPackage.UserModel" %>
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
    /* PAGE TITLE */
	h2 {
	    text-align: center;
	    margin-top: 30px;
	    color: #0a3d62;
	}
	
	/* SEARCH CONTAINER */
	.search-container {
	    width: 95%;
	    margin: 20px auto 0;
	    display: flex;
	    justify-content: flex-start;  /* aligns left */
	}
	
	/* SEARCH BOX */
	#searchInput {
	    padding: 10px 15px;
	    width: 300px;
	    border-radius: 25px;
	    border: 1px solid #ccc;
	    outline: none;
	    font-size: 14px;
	}
	
	#searchInput:focus {
	    border-color: #0a3d62;
	    box-shadow: 0 0 5px rgba(10, 61, 98, 0.3);
	}
	
	/* TABLE CONTAINER */
	table {
	    width: 95%;
	    margin: 20px auto 50px;
	    border-collapse: collapse;
	    background: white;
	    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
	    border-radius: 10px;
	    overflow: hidden;
	}
	
	/* TABLE HEADER */
	table th {
	    background-color: #0a3d62;
	    color: white;
	    padding: 14px;
	    font-size: 14px;
	    text-align: center;
	}
	
	/* REMOVE HEADER HOVER EFFECT */
	table th:hover {
	    background-color: #0a3d62;
	}
	
	/* TABLE BODY */
	table td {
	    padding: 12px;
	    text-align: center;
	    font-size: 14px;
	    border-bottom: 1px solid #eee;
	}
	
	/* ROW HOVER EFFECT */
	table tbody tr:hover {
	    background-color: #f1f5f9;
	}
	
	/* ACTION BUTTONS CONTAINER */
	.action-buttons {
	    display: flex;
	    justify-content: center;
	    gap: 10px;
	}
	
	/* ICON BUTTON STYLE */
	.icon-btn {
	    border: none;
	    background: none;
	    cursor: pointer;
	    font-size: 18px;
	    padding: 5px;
	    transition: 0.2s ease;
	}
	
	/* UPDATE ICON */
	.update-btn {
	    color: #27ae60;
	}
	
	.update-btn:hover {
	    transform: scale(1.2);
	}
	
	/* DELETE ICON */
	.delete-btn {
	    color: #e74c3c;  /* strong red */
	}
	
	.delete-btn:hover {
	    color: #c0392b;
	    transform: scale(1.2);
	}
	
	/* Admin badge styling */
	.admin-badge {
	    background-color: #fbc531;
	    color: #0a3d62;
	    padding: 3px 8px;
	    border-radius: 12px;
	    font-size: 12px;
	    font-weight: bold;
	    margin-left: 10px;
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
    String userRole = loggedUser.getRole(); // Assuming you have a role field in UserModel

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

<h2>
    <%= "admin".equalsIgnoreCase(userRole) ? "All Bookings" : "My Bookings" %>
</h2>

<div class="search-container">
    <input type="text" id="searchInput" placeholder="Search...">
</div>

<table>
	<tr>
		<th>Booking ID</th>
		<th>User ID</th>
		<th>Room Number</th>
		<th>Check-In Date</th>
		<th>Check-Out Date</th>
		<th>Adults</th>
		<th>Children</th>
		<th>Total Days</th>
		<th>Total Amount</th>
		<th>Booking Date</th>
		<th>Action</th>
	</tr>
	
	<%-- For Admin: Show all bookings --%>
	<c:if test="<%= \"admin\".equalsIgnoreCase(userRole) %>">
		<c:forEach var="booking" items="${allBookings}">
			<tr>
				<td>
				    <a href="ViewBookingServlet?booking_id=${booking.booking_id}"
				       style="text-decoration:none; color:#2752d6; font-weight:bold;">
				        ${booking.booking_id}
				    </a>
				</td>
				<td>${booking.user_id}</td>
				<td>${booking.room_no}</td>
				<td>${booking.checkin_date}</td>
				<td>${booking.checkout_date}</td>
				<td>${booking.adults}</td>
				<td>${booking.children}</td>
				<td>${booking.total_days}</td>
				<td>${booking.total_amount}</td>
				<td>${booking.booking_date}</td>
				<td>
				    <div class="action-buttons">
				        <!-- Update Button -->
				        <a href="updatebooking.jsp?booking_id=${booking.booking_id}&user_id=${booking.user_id}&room_no=${booking.room_no}&checkin_date=${booking.checkin_date}&checkout_date=${booking.checkout_date}&adults=${booking.adults}&children=${booking.children}&total_days=${booking.total_days}&total_amount=${booking.total_amount}&booking_date=${booking.booking_date}">
				            <button type="button" class="icon-btn update-btn" title="Update">
				                <i class="fa-solid fa-pen-to-square"></i>
				            </button>
				        </a>
				
				        <!-- Delete Button -->
				        <form action="DeleteBookingServlet" method="post" style="display:inline;">
				            <input type="hidden" name="booking_id" value="${booking.booking_id}"/>
				            <button type="submit" class="icon-btn delete-btn" title="Delete"
				                onclick="return confirm('Are you sure you want to delete this booking?');">
				                 <i class="fa-solid fa-trash"></i>
				            </button>
				        </form>
				    </div>
				</td>
			</tr>
		</c:forEach>
	</c:if>
	
	<%-- For Customer: Show only their own bookings --%>
	<c:if test="<%= !\"admin\".equalsIgnoreCase(userRole) %>">
		<c:forEach var="booking" items="${userBookings}">
			<tr>
				<td>
				    <a href="ViewBookingServlet?booking_id=${booking.booking_id}"
				       style="text-decoration:none; color:#2752d6; font-weight:bold;">
				        ${booking.booking_id}
				    </a>
				</td>
				<td>${booking.user_id}</td>
				<td>${booking.room_no}</td>
				<td>${booking.checkin_date}</td>
				<td>${booking.checkout_date}</td>
				<td>${booking.adults}</td>
				<td>${booking.children}</td>
				<td>${booking.total_days}</td>
				<td>${booking.total_amount}</td>
				<td>${booking.booking_date}</td>
				<td>
				    <div class="action-buttons">
				        <!-- Update Button -->
				        <a href="updatebooking.jsp?booking_id=${booking.booking_id}&user_id=${booking.user_id}&room_no=${booking.room_no}&checkin_date=${booking.checkin_date}&checkout_date=${booking.checkout_date}&adults=${booking.adults}&children=${booking.children}&total_days=${booking.total_days}&total_amount=${booking.total_amount}&booking_date=${booking.booking_date}">
				            <button type="button" class="icon-btn update-btn" title="Update">
				                <i class="fa-solid fa-pen-to-square"></i>
				            </button>
				        </a>
				
				        <!-- Delete Button -->
				        <form action="DeleteBookingServlet" method="post" style="display:inline;">
				            <input type="hidden" name="booking_id" value="${booking.booking_id}"/>
				            <button type="submit" class="icon-btn delete-btn" title="Delete"
				                onclick="return confirm('Are you sure you want to delete this booking?');">
				                 <i class="fa-solid fa-trash"></i>
				            </button>
				        </form>
				    </div>
				</td>
			</tr>
		</c:forEach>
	</c:if>
	
	<%-- Show message if no bookings found --%>
	<c:if test="${empty allBookings and empty userBookings}">
		<tr>
			<td colspan="11" style="text-align: center; padding: 30px; color: #666;">
				<i class="fa-solid fa-calendar-xmark" style="font-size: 24px; margin-bottom: 10px; display: block;"></i>
				No bookings found.
			</td>
		</tr>
	</c:if>
</table>

<script>
function filterTable(){
	var input, filter, table, tr, td, i, txtValue;
	input = document.getElementById("searchInput");
	filter = input.value.toUpperCase();
	table = document.querySelector("table");
	tr = table.getElementsByTagName("tr");
	
	for (i = 0; i < tr.length; i++) {
		td = tr[i].getElementsByTagName("td");
		for (var j = 0; j < td.length; j++){
			if (td[j]) {
				txtValue = td[j].textContent || td[j].innerText;
				if (txtValue.toUpperCase().indexOf(filter) > -1) {
					tr[i].style.display = "";
					break;
				} else {
					tr[i].style.display = "none";
				}
			}
		}
	}
}

document.getElementById("searchInput").addEventListener("input", filterTable);
</script>

</body>
</html>