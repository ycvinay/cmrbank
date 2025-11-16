<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<% 

	response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
	response.setHeader("Pragma", "no-cache");
	response.setDateHeader("Expires", 0);

	String firstName;
	if (session == null || session.getAttribute("firstName") == null) {
		response.sendRedirect("login.jsp");
	} 
		firstName = (String) session.getAttribute("firstName");
	
	%>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Withdraw Money - My Bank</title>
    <!-- <link rel="stylesheet" href="styles.css">  -->
    
    <style>
    /* General Body Style */
    body {
        font-family: Arial, sans-serif;
        background-color: #ECF0F1;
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

    /* Form and Main Section Style */
    main {
        text-align: center;
    }

    h2 {
        color: #34495E;
    }

    .form-container {
        display: flex;
        flex-direction: column;
        align-items: center;
        margin: 20px 0;
    }

    .form-container label {
        font-weight: bold;
        margin-bottom: 5px;
        color: #333;
        width: 100%;
        text-align: left;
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

    button {
        background-color: #2980b9; /* Blue */
        color: #fff;
        padding: 10px 20px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
        transition: background-color 0.3s ease, transform 0.3s ease;
    }

    button:hover {
        background-color: #3498db; /* Lighter Blue */
        transform: scale(1.05);
    }

    button:active {
        background-color: #1f65a8; /* Darker Blue */
    }

    /* Button Link Style */
    .button {
        display: inline-block;
        background-color: #2C3E50;
        color: white;
        padding: 10px 15px;
        margin-top: 15px;
        border-radius: 5px;
        text-decoration: none;
        transition: background-color 0.3s ease, transform 0.3s ease;
    }

    .button:hover {
        background-color: #34495E;
        transform: scale(1.05);
    }

    .button:active {
        background-color: #1f2c3a;
    }

    /* Message Styles */
    .success {
        color: green;
        font-weight: bold;
        margin-bottom: 15px;
    }

    .error {
        color: red;
        font-weight: bold;
        margin-bottom: 15px;
    }
</style>
    
</head>
<body>

	<header>
            <h1>Withdraw Money</h1>
            <nav>
                <a href="home.jsp">Home</a> |
                <a href="profile.jsp">Profile</a> |
                <a href="settings.jsp">Settings</a> |
                <a href="logoutServlet">Logout</a>
            </nav>
        </header>
    <div class="container">
        
        <main>
            <h2>Withdraw Money</h2>
            <% if (request.getParameter("success") != null) { %>
                <p class="success"><%= request.getParameter("success") %></p>
            <% } %>
            <% if (request.getParameter("error") != null) { %>
                <p class="error"><%= request.getParameter("error") %></p>
            <% } %>
            <form action="withdrawServlet" method="post" class="form-container">
                <label for="amount">Amount to Withdraw:</label>
                <input type="number" name="amount" id="amount" step="0.01" required>
                <button type="submit">Withdraw</button>
            </form>
            <a href="home.jsp" class="button">Back to home</a>
        </main>
    </div>
    
</body>
</html>
