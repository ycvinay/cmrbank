package com.example.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


//@WebServlet("/loginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            // Load the JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish a connection to the database
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/BankingDB", "root", "1234");

            // Create SQL query
            String sql = "SELECT id, first_name FROM users WHERE email = ? AND password = ?";

            // Create a PreparedStatement
            ps = conn.prepareStatement(sql);

            // Set parameters
            ps.setString(1, email);
            ps.setString(2, password);

            // Execute the query
            rs = ps.executeQuery();

            // Check if the user exists
            if (rs.next()) {
                // User exists, create session
                HttpSession session = request.getSession();
                session.setAttribute("userId", rs.getInt("id"));
                session.setAttribute("firstName", rs.getString("first_name"));

                session.setAttribute("successMessage", "Successfully Logged in!");
//                response.sendRedirect("login.jsp");
                // Redirect to home page
                response.sendRedirect("home.jsp");
            } else {
            	request.setAttribute("errorMessage", "Invalid Credentials");
                request.getRequestDispatcher("login.jsp").forward(request, response);
//                response.sendRedirect("login.jsp?error=Invalid email or password");
            }

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            // Handle exceptions (e.g., show error page)
        } finally {
            // Close resources
            if (rs != null) {
                try {
                    rs.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (ps != null) {
                try {
                    ps.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}

