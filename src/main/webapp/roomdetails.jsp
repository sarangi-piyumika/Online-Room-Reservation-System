<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="UserPackage.UserModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Room Details</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>

    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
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

    /* ================= TOP SECTION ================= */
    .top-section {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 30px 60px 10px 60px;
    }

    .top-section h2 {
        color: #0a3d62;
        margin: 0;
    }

    .add-btn {
        background-color: #28a745;
        color: white;
        padding: 10px 18px;
        border-radius: 6px;
        text-decoration: none;
        font-size: 14px;
        font-weight: bold;
    }

    .add-btn:hover {
        background-color: #1e7e34;
    }

    /* ================= ROOM CARDS ================= */
    .room-container {
        display: flex;
        flex-wrap: wrap;
        gap: 25px;
        padding: 20px 60px 60px 60px;
        justify-content: flex-start;
    }

    .room-card {
        width: 300px;
        background: white;
        border-radius: 12px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.1);
        overflow: hidden;
        transition: transform 0.3s ease;
    }

    .room-card:hover {
        transform: translateY(-8px);
    }

    .room-card img {
        width: 100%;
        height: 200px;
        object-fit: cover;
    }

    .room-content {
        padding: 20px;
        text-align: center;
    }

    .room-content h3 {
        margin: 10px 0;
        color: #0a3d62;
    }

    .room-content p {
        margin: 6px 0;
        font-size: 14px;
        color: #555;
    }

    .room-buttons {
        margin-top: 15px;
    }

    .room-buttons button {
        padding: 8px 14px;
        margin: 5px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 14px;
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
    
    .book-btn {
	    background-color: #fbc531;
	    color: black;
	    font-weight: bold;
	}
	
	.book-btn:hover {
	    background-color: #e1a900;
	}
	/* ===== ICON BUTTONS ===== */
	.icon-btn {
	    background: none;
	    border: none;
	    cursor: pointer;
	    font-size: 18px;
	    margin: 0 8px;
	    transition: transform 0.2s ease;
	}
	
	.icon-btn:hover {
	    transform: scale(1.2);
	}
	
	/* Update icon color */
	.update-icon {
	    color: #0a3d62;
	}
	
	/* Delete icon color */
	.delete-icon {
	    color: #dc3545;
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
    
 // ✅ NEW: Get user role (admin / customer)
    String userRole = loggedUser.getRole();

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

<!-- ================= TITLE + ADD BUTTON ================= -->
<div class="top-section">
    <h2>Room Details</h2>
    <%-- ✅ UPDATED: Only ADMIN can see Add New Room button --%>
    <% if ("admin".equalsIgnoreCase(userRole)) { %>
        <a href="insert.jsp" class="add-btn">+ Add New Room</a>
    <% } %>
</div>

<!-- ================= SEARCH SECTION (TEXT SEARCH) ================= -->
<div style="padding: 0 60px 20px 60px;">

    <form action="RoomsGetAll" method="get" 
          style="display:flex; gap:10px; align-items:center;">

        <label><strong>Search Room Type:</strong></label>

        <!-- Text input instead of dropdown -->
        <input type="text" 
               name="room_type" 
               placeholder="Enter room type..."
               value="${param.room_type}"
               style="padding:6px; width:200px;">

        <button type="submit" 
                style="padding:6px 12px; background:#0a3d62; color:white; border:none; border-radius:4px;">
            Search
        </button>

    </form>

</div>

<!-- ================= ROOM CARD SECTION ================= -->
<div class="room-container">

    <c:forEach var="room" items="${allRooms}">
    
        <div class="room-card">
        
            <!-- Room Image -->
            <img src="images/rooms/${room.room_image}" alt="Room Image">
            
            <div class="room-content">
            
                <h3>${room.room_type}</h3>
                <p><strong>Room No:</strong> ${room.room_no}</p>
                <p><strong>Price:</strong> LKR ${room.room_price}</p>

                <div class="room-buttons">
                
                    <!-- ✅ NEW: Book Now Button (Only if Logged In) -->
				    <% if (loggedUser != null) { %>
				        <a href="insertbooking.jsp?room_no=${room.room_no}&room_price=${room.room_price}">
				            <button type="button" class="book-btn">Book Now</button>
				        </a>
				    <% } else { %>
				        <a href="login.jsp">
				            <button type="button" class="book-btn">Book Now</button>
				        </a>
				    <% } %>
				    <br/>
				    <%-- ✅ UPDATED: Only ADMIN can see Update & Delete --%>
                <% if ("admin".equalsIgnoreCase(userRole)) { %>

                    <!-- Update Button -->
                    <a href="update.jsp?room_no=${room.room_no}&room_type=${room.room_type}&room_price=${room.room_price}&room_image=${room.room_image}">
                        <button type="button" class="icon-btn update-btn" title="Update">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </button>
                    </a>

                    <!-- Delete Button -->
                    <form action="DeleteServlet" method="post" style="display:inline;">
                        <input type="hidden" name="room_no" value="${room.room_no}"/>
                        <button type="submit" class="icon-btn delete-btn" title="Delete"
                            onclick="return confirm('Are you sure you want to delete this room?');">
                            <i class="fa-solid fa-trash"></i>
                        </button>
                    </form>

                <% } %>
                    

                </div>
            </div>
        </div>
        
    </c:forEach>

</div>

</body>
</html>
