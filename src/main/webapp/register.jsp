<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - My Bank</title>
    <!-- <style>
        .error-message {
	    color: red;
	    margin: 10px 0;
	}
    </style> -->
    
    <style>
    
    body {
            font-family: 'Arial', sans-serif;
            background-color: #ECF0F1;
           /*  /* margin: 0;
            padding: 0;
            color: #333;
            
            height: 90; /* Full viewport height */
            display: flex;
            align-items: center;
            justify-content: center; */ */
        }
    .container {
        width: 90%; /* Reduced width */
        max-width: 400px; /* Maximum width for the form */
        background: #fff;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        padding: 20px;
        box-sizing: border-box;
        margin: 20px auto; /* Centering the container with margin on top and bottom */
        background-color: #f9f9f9; /* Light background color */
    }

    header {
        background: #2C3E50;
        color: #ecf0f1;
        padding: 15px;
        border-radius: 8px 8px 0 0;
        text-align: center;
    }

    .form-container {
        display: flex;
        flex-direction: column;
    }

    .form-container label {
        font-weight: bold;
        margin-bottom: 5px;
    }

    .form-container input {
        width: 100%;
        padding: 10px;
        margin: 0 0;
        border: 1px solid #ddd;
        border-radius: 4px;
        box-sizing: border-box;
        font-size: 16px;
    }

    .form-container input:focus {
        border-color: #4CAF50;
        outline: none;
    }

    .form-container button {
        width: 100%;
        padding: 10px;
        background: #2C3E50;
        color: #fff;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 16px;
        margin-top: 10px;
    }

    .form-container button:hover {
        background: #34495E;
    }

    .error-message {
        color: red;
        margin: 10px 0;
        text-align: center;
    }
</style>
    
    <!-- <link rel="stylesheet" href="style.css"> -->
    
</head>
<body>
    <div class="container">
        <header>
            <h1>CMR Bank - Register</h1>
        </header>
        <main>
            <form action="register" method="post" class="form-container">
                <h2>Create an Account</h2>
                <label for="firstName">First Name:</label>
                <input type="text" id="firstName" name="firstName" required><br><br>
                
                <label for="lastName">Last Name:</label>
                <input type="text" id="lastName" name="lastName" required><br><br>
                
                <label for="age">Age:</label>
                <input type="number" id="age" name="age" required><br><br>
                
                <label for="phone">Phone Number:</label>
                <input type="tel" id="phone" name="phone" required><br><br>
                
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required><br><br>
                
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" required><br><br>
                
                <label for="confirmPassword">Confirm Password:</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required><br><br>
                
                <%
                	String errorMsg = (String) request.getAttribute("errorMessage");
                	if (errorMsg != null) {
                %>
                <div class="error-message"><%= errorMsg %></div>
                <%
                	}
                %>
                
                <button type="submit" class="button">Register</button>
            </form>
            <p>Already have an account? <a href="login.jsp">Login here</a>.</p>
        </main>
    </div>
</body>
</html>
