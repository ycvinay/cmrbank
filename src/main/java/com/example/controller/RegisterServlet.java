package com.example.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;



import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        int age = Integer.parseInt(request.getParameter("age"));
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
       

        if (password.equals(confirmPassword)) {
            Connection conn = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                // Load the JDBC driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Establish a connection to the database
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/BankingDB", "root", "1234");
                        
                
                String phoneQuery = "SELECT * FROM users WHERE phone_no = ?";
             // Example of checking if email or phone number already exists
                ps = conn.prepareStatement(phoneQuery);
                ps.setString(1, phone);
                rs = ps.executeQuery();
                if (rs.next()) {
                    request.setAttribute("errorMessage", "phone number already exists");
                    request.getRequestDispatcher("register.jsp").forward(request, response);
                    return;
                }
                
                String emailQuery = "SELECT * FROM users WHERE email = ?";

                ps = conn.prepareStatement(emailQuery);   
                ps.setString(1, email);
                   rs = ps.executeQuery();
                   if (rs.next()) {
                       request.setAttribute("errorMessage", "Email number already exists");
                       request.getRequestDispatcher("register.jsp").forward(request, response);
                       return;
                   }


                String sql = "INSERT INTO users (first_name, last_name, age, phone_no, email, password, balance) VALUES (?, ?, ?, ?, ?, ?, ?)";

                ps = conn.prepareStatement(sql);

                // Set parameters
                ps.setString(1, firstName);
                ps.setString(2, lastName);
                ps.setInt(3, age);
                ps.setString(4, phone);
                ps.setString(5, email);
                ps.setString(6, password);
                ps.setDouble(7, 0.00); // Set initial balance to 0.00

                // Execute the query
                ps.executeUpdate();

                // Redirect to login page with success message
                HttpSession session = request.getSession();
                session.setAttribute("successMessage", "Successfully Registered!");
                response.sendRedirect("login.jsp");
//                response.sendRedirect("login.jsp?success=Registration successful");

            } catch (ClassNotFoundException | SQLException e) {
                e.printStackTrace();
                // Handle exceptions
                response.sendRedirect("register.jsp?error=An error occurred. Please try again.");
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
        } else {
            // Handle password mismatch
            response.sendRedirect("register.jsp?error=Passwords do not match");
        }
    }
}
