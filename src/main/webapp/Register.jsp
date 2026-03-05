<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

	<style>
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
	
		/* AUTH BUTTONS CONTAINER (Same as Home.jsp) */
		.auth-buttons {
		    display: flex;
		    align-items: center;
		}
		
		/* General button style */
		.auth-buttons a {
		    text-decoration: none;
		    padding: 8px 14px;
		    margin-left: 10px;
		    border-radius: 4px;
		    font-size: 14px;
		}
		
		/* LOGIN BUTTON (Same as Home.jsp) */
		.login {
		    background: transparent;
		    border: 1px solid white;
		    color: white;
		}

	/* Registration container */
	.register-container {
	    display: flex;
	    justify-content: center;
	    align-items: center;
	    margin: 50px 0;
	}
	
	/* Card */
	.register-card {
	    background-color: #ffffff;
	    width: 750px;
	    padding: 35px;
	    border-radius: 12px;
	    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
	}
	
	.register-card h2 {
	    text-align: center;
	    margin-bottom: 30px;
	    color: #111827;
	}
	
	/* Form layout */
	.form-row {
	    display: flex;
	    gap: 30px;
	    margin-bottom: 20px;
	}
	
	.form-group {
	    width: 50%;
	}
	
	.form-group label {
	    font-size: 14px;
	    font-weight: bold;
	    color: #374151;
	}
	
	.form-group input {
	    width: 100%;
	    padding: 10px;
	    margin-top: 6px;
	    border: 1px solid #d1d5db;
	    border-radius: 6px;
	}
	
	.form-group input:focus {
	    outline: none;
	    border-color: #2563eb;
	}
	
	/* Button */
	.register-btn {
	    width: 100%;
	    padding: 12px;
	    background-color: #2563eb;
	    border: none;
	    border-radius: 6px;
	    color: #ffffff;
	    font-size: 16px;
	    cursor: pointer;
	    margin-top: 10px;
	}
	
	.register-btn:hover {
	    background-color: #1d4ed8;
	}
	
	/* Footer text */
	.register-card p {
	    text-align: center;
	    margin-top: 15px;
	    font-size: 14px;
	}
	
	.register-card a {
	    color: #2563eb;
	    text-decoration: none;
	}
	
	.register-card a:hover {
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
	    
	        <!-- Right Side Buttons -->
	    <div class="auth-buttons">
	        <a href="login.jsp" class="login">Login</a>
	    </div>
	    
	</div>
	
	<!-- Registration Form -->
	<div class="register-container">
	    <div class="register-card">
	        <h2>Create Account</h2>
	
	        <form action="UserInsertServlet" method="post">
	
	            <div class="form-row">
	                <div class="form-group">
	                    <label>Name</label>
	                    <input type="text" name="name" required>
	                </div>
	
	                <div class="form-group">
	                    <label>Email</label>
	                    <input type="email" name="email" required>
	                </div>
	            </div>
	
	            <div class="form-row">
	                <div class="form-group">
	                    <label>Password</label>
	                    <input type="text" name="password" required>
	                </div>
	
	                <div class="form-group">
	                    <label>Contact Number</label>
	                    <input type="text" name="phone" pattern="[0-9]{10,}" title="Phone number must contain at least 10 digits" required>
	                </div>
	            </div>
	
	            <div class="form-row">
	                <div class="form-group">
	                    <label>Address</label>
	                    <input type="text" name="address" required>
	                </div>
	
	                <div class="form-group">
	                    <label>NIC Number</label>
	                    <input type="text" name="nic" pattern="[0-9]{10}"  maxlength="10" title="NIC must contain exactly 10 digits" required>
	                </div>
	            </div>
	            
			    <div class="form-row">
			        <div class="form-group">
			            <label>User Role</label>
			            <select name="role" required>
			                <option value="">-- Select Role --</option>
			                <option value="CUSTOMER">Customer</option>
			                <option value="ADMIN">Admin</option>
			            </select>
			        </div>
			    </div>
	
	            <button type="submit" class="register-btn">Register</button>
	        </form>
	
	        <p>
	            Already have an account?
	            <a href="login.jsp">Login</a>
	        </p>
	    </div>
	</div>

</body>
</html>