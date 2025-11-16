<%@page import="org.apache.catalina.connector.Response"%>
<%@page import="java.awt.image.RescaleOp"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>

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
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - My Bank</title>
    <!-- <link rel="stylesheet" href="styles.css"> -->
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #E0F7FA;
            margin: 0;
            padding: 0;
            color: #333;
           
        }

        .container {
            width: 90%;
            max-width: 900px;
            min-height:100vh;
            margin: 10px auto;
            height:70vh;
            padding: 20px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.2);
        }

        header {
            background: #2C3E50;
            color: #ecf0f1;
            padding: 20px;
            text-align: center;
            border-radius: 8px 8px 0 0;
            margin-bottom: 20px;
        }

        header h1 {
            margin: 0;
            font-size: 28px;
        }

        nav {
            margin-top: 10px;
        }

        nav a {
            color: #ecf0f1;
            text-decoration: none;
            font-weight: bold;
            margin: 0 15px;
            font-size: 16px;
        }

        nav a:hover {
            text-decoration: underline;
        }

        main {
            text-align: center;
        }

        h2 {
            color: red;
            margin-bottom: 30px;
            font-size: 24px;
        }

        .button-container {
            display: flex;
            flex-wrap: wrap;
            gap: 15px; /* Space between buttons */
            justify-content: center; /* Center buttons horizontally */
        }

        .button {
            background: #2C3E50;
            color: #fff;
            border: none;
            padding: 15px 30px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 18px;
            text-decoration: none;
            margin: 10px;
            transition: background 0.3s ease, transform 0.3s ease;
            display: inline-block;
        }

        .button:hover {
            background: #34495E;
            transform: scale(1.05);
        }

        .button:active {
            background: #1f65a8;
        }

        @media (max-width: 600px) {
            .button-container {
                flex-direction: column;
            }
            .button {
                width: 100%;
                padding: 15px;
            }
        }
        .success-message {
    color: green;
    background-color: #e0f8e0; /* Light green background */
    border: 1px solid #b2d8b2; /* Green border */
    padding: 10px;
    border-radius: 5px;
    margin-left:10px; 
    width: 90%;
    max-width: 900px;
    margin: 10px auto;
	}
	
	.footer {
    background-color: #2C3E50; /* Dark Slate Blue */
    color: #ECF0F1; /* Light Grey */
    text-align: center;
    padding: 10px;
    position: relative;
    bottom: 0;
    width: 100%;
    font-size: 14px;
}

.footer a {
    color: #F39C12; /* Bright Orange for links */
    text-decoration: none;
}

.footer a:hover {
    text-decoration: underline;
}
    </style>
</head>
<body>
	<header>
            <h1>Welcome to YC Bank</h1>
            <nav>
                <a href="profile.jsp">Profile</a> |
                <a href="settings.jsp">Settings</a> |
                <a href="logoutServlet">Logout</a>
            </nav>
        </header>
	
    <div class="container">
        <main>
         <%
                	String successMsg = (String) session.getAttribute("successMessage");
                	if (successMsg != null) {
                %>
                <div class="success-message"><%= successMsg %></div>
                <%
                	session.removeAttribute("successMessage");
                	}
                %>
            
            <h2>Hello, <%= firstName %>!</h2>
            
            <div class="button-container">
                <a href="deposit.jsp" class="button">Deposit Money</a>
                <a href="transfer.jsp" class="button">Transfer Money</a>
                <a href="withdraw.jsp" class="button">Withdraw Money</a>
                <a href="transactionHistoryServlet" class="button">View Transaction History</a>
                <a href="checkBalanceServlet" class="button">Check Balance</a>
                

            </div>
            
            
        </main>
    </div>
       
 <footer class="footer">
    <p>&copy; 2024 CMR Bank. All rights reserved.</p>
    <p><a href="#privacy-policy.jsp">Privacy Policy</a> | <a href="#terms-of-service.jsp">Terms of Service</a></p>
</footer>
</body>
</html>
