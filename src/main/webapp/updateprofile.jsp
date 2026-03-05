<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="UserPackage.UserModel" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Profile</title>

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
    /* ============================= */
	/* UPDATE PROFILE FORM UI */
	/* ============================= */
	
	form {
	    width: 420px;
	    margin: 65px auto;
	    background: white;
	    padding: 25px;
	    border-radius: 12px;
	    box-shadow: 0 8px 20px rgba(0,0,0,0.08);
	}
	
	table {
	    width: 100%;
	}
	
	table tr td:first-child {
	    font-weight: 600;
	    padding: 8px 10px 8px 0;
	    color: #333;
	    width: 40%;
	}
	
	table tr td:last-child {
	    padding: 8px 0;
	}
	
	input[type="text"] {
	    width: 100%;
	    padding: 8px 3px;
	    border-radius: 6px;
	    border: 1px solid #ccc;
	    font-size: 13px;
	    transition: 0.3s;
	}
	
	input[type="text"]:focus {
	    border-color: #0a3d62;
	    outline: none;
	    box-shadow: 0 0 5px rgba(10, 61, 98, 0.2);
	}
	
	input[readonly] {
	    background: #f1f1f1;
	    cursor: not-allowed;
	}
	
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
	h2 {
	    text-align: center;
	    margin-top: 40px;
	    margin-bottom: -30px; /* Pull form slightly up */
	    font-size: 28px;
	    letter-spacing: 1px;
	    text-shadow: 0 3px 8px rgba(0,0,0,0.4);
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

<!-- Update User Profile -->
	<%
	    if (loggedUser == null) {
	        response.sendRedirect("login.jsp");
	        return;
	    }
	
	    String id = String.valueOf(loggedUser.getId());
	    String name = loggedUser.getName();
	    String email = loggedUser.getEmail();
	    String password = loggedUser.getPassword();
	    String phone = loggedUser.getPhone();
	    String address = loggedUser.getAddress();
	    String nic = loggedUser.getNic();
	    String role = loggedUser.getRole();
	%>
	<h2>Update Profile</h2>
	<form action="UpdateProfileServlet" method="post">
	<table>
		<tr>
			<td>ID:</td>
			<td><input type="text" id="id" name="id" value="<%=id%>" readonly></td>
		</tr>
		<tr>
			<td>Name:</td>
			<td><input type="text" id="name" name="name" value="<%=name%>" required></td>
		</tr>
		<tr>
			<td>Email:</td>
			<td><input type="text" id="email" name="email" value="<%=email%>" required></td>
		</tr>
		<tr>
			<td>Password:</td>
			<td><input type="text" id="password" name="password" value="<%=password%>" required></td>
		</tr>
		<tr>
			<td>Contact Number:</td>
			<td><input type="text" id="phone" name="phone" value="<%=phone%>" required></td>
		</tr>
		<tr>
			<td>Address:</td>
			<td><input type="text" id="address" name="address" value="<%=address%>" required></td>
		</tr>
		<tr>
			<td>NIC Number:</td>
			<td><input type="text" id="nic" name="nic" value="<%=nic%>" required></td>
		</tr>		
		<tr>
		    <td>User Role:</td>
		    <td><input type="text" id="role" name="role"value="<%=role%>" readonly></td>
		</tr>
		<tr>
			<td colspan="2"><input type="submit" value="Submit"></td>
		</tr>
	</table>
	</form>

</body>
</html>