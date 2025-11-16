<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deposit Money</title>
    <!-- <link rel="stylesheet" href="styles.css"> -->
    <style>
    /* General Body Style */
    body {
        font-family: Arial, sans-serif;
        background-color: #ECF0F1; /* Light Gray */
        margin: 0;
        padding: 20px;
        color: #333;
    }

    /* Header Style */
    header {
        background-color: #2C3E50; /* Dark Slate Gray */
        color: #ecf0f1;
        padding: 15px;
        border-radius: 8px;
        text-align: center;
        margin-bottom: 20px;
    }

    header h1 {
        margin: 0;
        font-size: 24px;
    }

    /* Navigation Links Style */
    nav {
        margin-top: 10px;
    }

    nav a {
        color: #ecf0f1;
        text-decoration: none;
        font-size: 16px;
        margin: 0 10px;
    }

    nav a:hover {
        text-decoration: underline;
    }

    /* Container Style */
    .container {
        width: 100%;
        max-width: 500px;
        margin: 50px auto;
        background-color: #fff;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    }

    /* Form Style */
    .form-container {
        display: flex;
        flex-direction: column;
    }

    .form-container label {
        font-weight: bold;
        margin-bottom: 5px;
        color: #333;
    }

    .form-container input {
        width: 90%;
        padding: 10px;
        margin-bottom: 15px;
        border: 1px solid #ddd;
        border-radius: 4px;
        font-size: 16px;
    }

    .form-container input:focus {
        border-color: #3498db; /* Blue Border */
        outline: none;
    }

    /* Button Style */
    .button {
        background-color: #2980b9; /* Blue */
        color: #fff;
        width: %;
        padding: 10px 20px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
        text-align: center;
        transition: background-color 0.3s ease, transform 0.3s ease;
    }

    .button:hover {
        background-color: #3498db; /* Lighter Blue */
        transform: scale(1.05);
    }

    .button:active {
        background-color: #1f65a8; /* Darker Blue */
    }

    /* Message Container Style */
    .message-container {
        text-align: center;
        margin-top: 20px;
    }
    

    .success-message {
        color: green;
        font-weight: bold;
    }

    .error-message {
        color: red;
        font-weight: bold;
    }
    
</style>
    
</head>
<body>


    <header>
            <h1>Deposit Money</h1>
            <nav>
                <a href="home.jsp">Home</a> |
                <a href="logoutServlet">Logout</a>
            </nav>
        </header>
    <div class="container">
        <form action="deposit" method="post" class="form-container">
            <label for="amount">Amount:</label>
            <input type="number" id="amount" name="amount" step="0.01" required>
            <button type="submit" class="button">Deposit</button>
        </form>

        <!-- Display success or error messages -->
        <div class="message-container">
            <%= request.getParameter("error") != null ? "<p class='error-message'>" + request.getParameter("error") + "</p>" : "" %>
            <%= request.getParameter("message") != null ? "<p class='success-message'>" + session.getAttribute("successMessage") + "</p>" : "" %>
        </div>
    </div>

    <footer class="footer">
        <p>&copy; 2024 CMR Bank. All rights reserved.</p>
        <p><a href="#privacy-policy.jsp">Privacy Policy</a> | <a href="#terms-of-service.jsp">Terms of Service</a></p>
    </footer>
	
</body>
</html>
