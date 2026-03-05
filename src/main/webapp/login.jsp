<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

	<style>
	/* Reset */
	* {
	    margin: 0;
	    padding: 0;
	    box-sizing: border-box;
	    font-family: Arial, Helvetica, sans-serif;
	}
	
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
		    color: #38bdf8;   /* same hover color */
		    text-decoration: none;
		}
		
		/* AUTH BUTTON CONTAINER (Same as Home.jsp) */
		.auth-buttons {
		    display: flex;
		    align-items: center;
		}
		
		/* General button spacing */
		.auth-buttons a {
		    text-decoration: none;
		    padding: 8px 14px;
		    margin-left: 10px;
		    border-radius: 4px;
		    font-size: 14px;
		}
		
		/* REGISTER BUTTON (Same as Home.jsp) */
		.register {
		    background: #fbc531;
		    color: black;
		    font-weight: bold;
		}

	/* Login container */
	.login-container {
	    height: calc(100vh - 70px);
	    display: flex;
	    justify-content: center;
	    align-items: center;
	}
	
	/* Login box */
	.login-box {
	    background: rgba(255, 255, 255, 0.95);
	    padding: 35px;
	    width: 350px;
	    border-radius: 10px;
	    box-shadow: 0 10px 25px rgba(0,0,0,0.3);
	}
	
	.login-box h2 {
	    text-align: center;
	    margin-bottom: 25px;
	    color: #333;
	}
	
	/* Form */
	.login-box label {
	    font-weight: bold;
	    font-size: 14px;
	}
	
	.login-box input {
	    width: 100%;
	    padding: 10px;
	    margin: 8px 0 18px 0;
	    border: 1px solid #ccc;
	    border-radius: 5px;
	}
	
	.login-box input:focus {
	    outline: none;
	    border-color: #007bff;
	}
	
	/* Button */
	.login-box button {
	    width: 100%;
	    padding: 10px;
	    background-color: #007bff;
	    border: none;
	    color: #fff;
	    font-size: 16px;
	    border-radius: 5px;
	    cursor: pointer;
	}
	
	.login-box button:hover {
	    background-color: #0056b3;
	}
	
	/* Extra links */
	.login-box p {
	    text-align: center;
	    margin-top: 15px;
	    font-size: 14px;
	}
	
	.login-box p a {
	    color: #007bff;
	    text-decoration: none;
	}
	
	.login-box p a:hover {
	    text-decoration: underline;
	}
	</style>

</head>
<body>
	<!-- NAVBAR -->
	<div class="navbar">
	    <div class="logo"><i>Ocean View Hotel</i></div>
	
	    <div class="nav-links">
	        <a href="Home.jsp">Home</a>
	        <a href="about.jsp">About Us</a>
	        <a href="services.jsp">Services</a>
	        <a href="contact.jsp">Contact Us</a>
	        <a href="help.jsp">Help</a>
	    </div>
	            <!-- Register Button Section -->
		    <div class="auth-buttons">
		        <a href="Register.jsp" class="register">Register</a>
		    </div>
	   
	</div>
	
	<!-- Login Form -->
	<div class="login-container">
	    <div class="login-box">
	        <h2>Login</h2>
	
	        <form action="LoginServlet" method="post">
	            <label>Email</label>
	            <input type="email" name="email" placeholder="Enter your email" required>
	
	            <label>Password</label>
	            <input type="password" name="password" placeholder="Enter your password" required>
	
	            <button type="submit">Login</button>
	        </form>
	
	        <p>
	            Don’t have an account?
	            <a href="Register.jsp">Register</a>
	        </p>
	    </div>
	</div>

</body>
</html>