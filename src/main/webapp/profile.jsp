<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile - My Bank</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
<header>
            <h1>User Profile</h1>
            <nav>
                <a href="home.jsp">Home</a> |
                <a href="logoutServlet">Logout</a>
            </nav>
        </header>
    <div class="container">
        
        <main>
            <div class="profile-container">
                <h2>Profile Information</h2>
                
                <div class="profile-details">
                    <label for="firstName">First Name:</label>
                    <p><%= session.getAttribute("firstName") %></p>
                    
                    <label for="lastName">Last Name:</label>
                    <p><%= session.getAttribute("lastName") %></p>
                    
                    <label for="email">Email:</label>
                    <p><%= session.getAttribute("email") %></p>
                    
                    <label for="phone">Phone Number:</label>
                    <p><%= session.getAttribute("phone") %></p>
                    
                    <!-- Add more profile fields as necessary -->
                </div>

                <a href="#editProfile.jsp" class="button">Edit Profile</a>
            </div>
        </main>
    </div>
</body>
</html>
