<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%-- <%@ include file="header.jsp" %> --%>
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
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Check Balance - My Bank</title>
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

    /* Heading Style */
    h2 {
        font-size: 22px;
        color: #2C3E50; /* Dark Slate Gray */
        margin-top: 0;
        text-align: center;
    }

    /* Paragraph Style */
    p {
        font-size: 18px;
        color: #333;
        text-align: center;
        margin-bottom: 20px;
    }

    /* Button Style */
    .button {
        display: inline-block;
        background-color: #2980b9; /* Blue */
        color: #fff;
        padding: 10px 20px;
        text-decoration: none;
        border-radius: 5px;
        font-size: 16px;
        margin: 0 auto;
        display: block; /* Center the button */
        text-align: center;
        max-width:200px;
        transition: background-color 0.3s ease, transform 0.3s ease;
    }

    .button:hover {
        background-color: #3498db; /* Lighter Blue */
        transform: scale(1);
    }

    .button:active {
        background-color: #1f65a8; /* Darker Blue */
    }
    .balance{
    font-size:34px;
    }
    
</style>
    
</head>
<body>
<header>
            <h1>Transfer Money</h1>
            <nav>
                <a href="home.jsp">Home</a> |
                <a href="logoutServlet">Logout</a>
            </nav>
        </header>

	<h2>Bank account balance fetched successfully</h2>
	<p>Your current balance is :</p><p class="balance"> ₹<%= request.getAttribute("balance") %></p>
	<a href="home.jsp" class="button">Back to home</a>

</body>
</html>