<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Settings - My Bank</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

	<header>
            <h1>Settings</h1>
            <nav>
                <a href="home.jsp">Home</a> |
                <a href="logoutServlet">Logout</a>
            </nav>
        </header>
    <div class="container">
        
        <main>
            <form action="updateSettings" method="post" class="settings-form">
                <h2>Update Your Settings</h2>
                
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<%= session.getAttribute("email") %>" required><br><br>
                
                <label for="phone">Phone Number:</label>
                <input type="tel" id="phone" name="phone" value="<%= session.getAttribute("phone") %>" required><br><br>
                
                <label for="password">New Password:</label>
                <input type="password" id="password" name="password"><br><br>
                
                <label for="confirmPassword">Confirm Password:</label>
                <input type="password" id="confirmPassword" name="confirmPassword"><br><br>
                
                <button type="submit" class="button">Save Changes</button>
            </form>
        </main>
    </div>
</body>
</html>
