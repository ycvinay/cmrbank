<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.Transaction" %>
<%@ page import="java.util.List" %>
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
    <title>Transaction History</title>
    
    <link rel="stylesheet" href="styles.css">
</head>
<body>
	<header>
            <h1>Transaction History</h1>
            <nav>
                <a href="home.jsp">Home</a> |
                <a href="logoutServlet">Logout</a>
            </nav>
        </header>
    <div class="container">
        
        <main>
            <table>
                <thead>
                    <tr>
                        <th>Transaction ID</th>
                        <th>Type</th>
                        <th>Amount</th>
                        <th>Date & Time</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        
                        if (session != null) {
                            List<Transaction> transactionHistory = (List<Transaction>) session.getAttribute("transactionHistory");

                            if (transactionHistory != null && !transactionHistory.isEmpty()) {
                                for (Transaction transaction : transactionHistory) {
                    %>
                    <tr>
                        <td><%= transaction.getTransactionId() %></td>
                        <td><%= transaction.getTransactionType() %></td>
                        <td><%= transaction.getAmount() %></td>
                        <td><%= transaction.getTimestamp() %></td>
                    </tr>
                    <%
                                }
                            } else {
                    %>
                    <tr>
                        <td colspan="4" class="no-transactions">No transactions found.</td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="4" class="no-transactions">Session expired or user not logged in.</td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </main>
    </div>
</body>
</html>
