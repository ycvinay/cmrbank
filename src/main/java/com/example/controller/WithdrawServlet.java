package com.example.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class WithdrawServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            // User is not logged in, redirect to login page
            resp.sendRedirect("login.jsp");
            return;
        }
        
        int userId = (int) session.getAttribute("userId");
        double amountToWithdraw = Double.parseDouble(req.getParameter("amount"));

        Connection conn = null;
        PreparedStatement balanceUpdateStmt = null;
        PreparedStatement transactionInsertStmt = null;

        try {
            // Load the JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish a connection to the database
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/BankingDB", "root", "1234");

            // Start a transaction
            conn.setAutoCommit(false);

            // Step 1: Update the user balance
            String updateBalanceSql = "UPDATE users SET balance = balance - ? WHERE id = ? AND balance >= ?";
            balanceUpdateStmt = conn.prepareStatement(updateBalanceSql);
            balanceUpdateStmt.setDouble(1, amountToWithdraw);
            balanceUpdateStmt.setInt(2, userId);
            balanceUpdateStmt.setDouble(3, amountToWithdraw);

            int rowsUpdated = balanceUpdateStmt.executeUpdate();

            if (rowsUpdated == 0) {
                // Insufficient funds or user not found
                conn.rollback();
                resp.sendRedirect("withdraw.jsp?error=Insufficient%20funds%20or%20error%20in%20withdrawal");
                return;
            }

            // Step 2: Store the transaction history
            String insertTransactionSql = "INSERT INTO transactions (user_id, transaction_type, amount, timestamp) VALUES (?, ?, ?, NOW())";
            transactionInsertStmt = conn.prepareStatement(insertTransactionSql);
            transactionInsertStmt.setInt(1, userId);
            transactionInsertStmt.setString(2, "withdraw");
            transactionInsertStmt.setDouble(3, amountToWithdraw);
            transactionInsertStmt.executeUpdate();

            // Commit the transaction
            conn.commit();

            // Redirect to a success page
            session.setAttribute("successMessage", "₹ " + amountToWithdraw + " Withdrawn Successfully!");
            resp.sendRedirect("home.jsp");

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            try {
                if (conn != null) {
                    conn.rollback();
                }
            } catch (SQLException se) {
                se.printStackTrace();
            }
            resp.sendRedirect("withdraw.jsp?error=An%20error%20occurred.%20Please%20try%20again.");
        } finally {
            try {
                if (balanceUpdateStmt != null) {
                    balanceUpdateStmt.close();
                }
                if (transactionInsertStmt != null) {
                    transactionInsertStmt.close();
                }
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException se) {
                se.printStackTrace();
            }
        }
        
	}
	
}