<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - My Bank</title>
    <!-- <link rel="stylesheet" href="styles.css"> -->
    
   <style>
        /* General Body Style */
        body {
            font-family: Arial, sans-serif;
            background-color: #E0F7FA; /* Light Sky Blue */
            margin: 0;
            padding: 10px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        /* Header Style */
        header {
        background: #2C3E50;
        color: #ecf0f1;
        padding: 15px;
        border-radius: 8px 8px 0 0;
        text-align: center;
    }

        /* Container Style */
        .container {
            width: 350px; /* Adjust the width as needed */
            padding: 20px;
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.2);
            text-align: center;
        }

        /* Form Style */
        form {
            margin: 0;
        }

        label {
            display: block;
            margin: 10px 0 5px;
            text-align: left;
        }

        input[type="text"], input[type="number"], input[type="email"], input[type="password"], input[type="tel"] {
            width: 100%;
            padding: 10px;
            border-radius: 4px;
            border: 1px solid #ccc;
            margin-bottom: 10px;
            box-sizing: border-box;
        }

        /* Button Style */
        button {
            width: 100%;
            padding: 12px;
            background-color: #2C3E50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
            font-size: 1rem;
        }

        button:hover {
            background-color: #34495E;
        }

        /* Additional Styles */
        h2 {
            margin-bottom: 20px;
        }

        p {
            margin-top: 0;
        }
        
        .error-message {
        color: red;
        margin-bottom: 15px;
        text-align: center;
    }
    
   .success-message {
    color: green;
    background-color: #e0f8e0; /* Light green background */
    border: 1px solid #b2d8b2; /* Green border */
    padding: 10px;
    border-radius: 5px;
    margin: 10px 50px;
    width: 350px;
}
    </style>

</head>
<body>
    <div class="container">
        <header>
            <h1>CMR Bank<!--  - Login --></h1>
        </header>
        <main>
            <form action="login" method="post" class="form-container">
                <h2>Login to Your Account</h2>
                
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required><br><br><br>
                
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" required><br><br><br>
                
                <%
                	String errorMsg = (String) request.getAttribute("errorMessage");
                	if (errorMsg != null) {
                %>
                <div class="error-message"><%= errorMsg %></div>
                <%
                	}
                %>
                
                <button type="submit" class="button">Login</button>
            </form>
            <p>Don't have an account? <a href="register.jsp">Register here</a>.</p>
        </main>
    </div>
    <%
                	String successMsg = (String) session.getAttribute("successMessage");
                	if (successMsg != null) {
                %>
                <div class="success-message"><%= successMsg %></div>
                <%
                	session.removeAttribute("successMessage");
                	}
                %>
</body>
</html>
