package com.example.dao;

import com.example.model.Transaction;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TransactionDAO {
	
	private static final String DB_URL = "jdbc:mysql://localhost:3306/BankingDB";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "1234";
    
    static {
    	try {
    		Class.forName("com.mysql.cj.jdbc.Driver");
    	} catch (ClassNotFoundException e) {
    		e.printStackTrace();
    	}
    }
    
    public boolean depositMoney(int userId, double amount) {
    	Connection conn = null;
        PreparedStatement psUpdateBalance = null;
        PreparedStatement psInsertTransaction = null;
        boolean success = false;
        try {
        	conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            conn.setAutoCommit(false);
            
            String updateBalanceSql = "UPDATE users SET balance = balance + ? WHERE id = ?";
            psUpdateBalance = conn.prepareStatement(updateBalanceSql);
            psUpdateBalance.setDouble(1, amount);
            psUpdateBalance.setInt(2, userId);
            int rowsAffected = psUpdateBalance.executeUpdate();
            
            if (rowsAffected > 0) {
                // Insert transaction record
                String insertTransactionSql = "INSERT INTO transactions (user_id, transaction_type, amount) VALUES (?, ?, ?)";
                psInsertTransaction = conn.prepareStatement(insertTransactionSql);
                psInsertTransaction.setInt(1, userId);
                psInsertTransaction.setString(2, "Deposit");
                psInsertTransaction.setDouble(3, amount);
                psInsertTransaction.executeUpdate();

                conn.commit(); // Commit transaction
                success = true;
            } else {
                conn.rollback(); // Rollback transaction in case of failure
            }
        } catch (SQLException e) {
        	e.printStackTrace();
        } finally {
        	try {
                if (psInsertTransaction != null) psInsertTransaction.close();
                if (psUpdateBalance != null) psUpdateBalance.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return success;
	}

	public double getBalance(int userId) {
		Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        double balance = 0.0;
        
        try {
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            String sql = "SELECT balance FROM users WHERE id = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();

            if (rs.next()) {
                balance = rs.getDouble("balance");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        return balance;
	}
	
	public List<Transaction> getAllTransactions(int userId) {
		List<Transaction> transactions = new ArrayList<Transaction>();
		
		String query = "SELECT * FROM transactions WHERE user_id = ? ORDER BY timestamp DESC";
		
		Connection conn= null;
        PreparedStatement ps = null;;
		try {
			conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
			ps = conn.prepareStatement(query);
			
			ps.setInt(1, userId);
			ResultSet rs = ps.executeQuery();
			
			while (rs.next()) {
				Transaction transaction = new Transaction();
				
				transaction.setTransactionId(rs.getInt("transaction_id"));
				transaction.setUserId(rs.getInt("user_id"));
				transaction.setTransactionType(rs.getString("transaction_type"));
                transaction.setAmount(rs.getDouble("amount"));
                transaction.setTimestamp(rs.getTimestamp("timestamp"));
//                transaction.setUserBalance(rs.getDouble("user_balance"));
				
				transactions.add(transaction);
			} 
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return transactions;
	}
	
	public boolean transferMoney(int senderId, String phoneNumber, double amount) throws SQLException {
        Connection conn = null;
        PreparedStatement deductStmt = null;
        PreparedStatement addStmt = null;
        PreparedStatement findRecipientStmt = null;
        PreparedStatement recordTransactionStmt = null;

        try {
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            conn.setAutoCommit(false); // Start transaction

            // Step 1: Find the recipient's user ID based on phone number
            String findRecipientQuery = "SELECT id FROM users WHERE phone_no = ?";
            findRecipientStmt = conn.prepareStatement(findRecipientQuery);
            findRecipientStmt.setString(1, phoneNumber);
            ResultSet recipientRs = findRecipientStmt.executeQuery();

            if (!recipientRs.next()) {
                conn.rollback(); // No recipient found
                return false;
            }
            int recipientId = recipientRs.getInt("id");

            // Step 2: Deduct the amount from the sender's balance if sufficient funds are available
            String deductQuery = "UPDATE users SET balance = balance - ? WHERE id = ? AND balance >= ?";
            deductStmt = conn.prepareStatement(deductQuery);
            deductStmt.setDouble(1, amount);
            deductStmt.setInt(2, senderId);
            deductStmt.setDouble(3, amount);

            int rowsAffected = deductStmt.executeUpdate();
            if (rowsAffected == 0) {
                conn.rollback(); // Insufficient funds or no update
                return false;
            }

            // Step 3: Add the amount to the recipient's balance
            String addQuery = "UPDATE users SET balance = balance + ? WHERE id = ?";
            addStmt = conn.prepareStatement(addQuery);
            addStmt.setDouble(1, amount);
            addStmt.setInt(2, recipientId);
            addStmt.executeUpdate();

            // Step 4: Record the transaction for the sender
            String senderTransactionQuery = "INSERT INTO transactions (user_id, transaction_type, amount, timestamp) VALUES (?, 'Transfer Sent', ?, NOW())";
            recordTransactionStmt = conn.prepareStatement(senderTransactionQuery);
            recordTransactionStmt.setInt(1, senderId);
            recordTransactionStmt.setDouble(2, amount);
            recordTransactionStmt.executeUpdate();

            // Step 5: Record the transaction for the recipient
            String recipientTransactionQuery = "INSERT INTO transactions (user_id, transaction_type, amount, timestamp) VALUES (?, 'Transfer Received', ?, NOW())";
            recordTransactionStmt = conn.prepareStatement(recipientTransactionQuery);
            recordTransactionStmt.setInt(1, recipientId);
            recordTransactionStmt.setDouble(2, amount);
            recordTransactionStmt.executeUpdate();

            conn.commit(); // Commit the transaction
            return true;
        } catch (SQLException e) {
            if (conn != null) {
                conn.rollback(); // Rollback in case of any error
            }
            throw e;
        } finally {
            // Clean up resources
            if (findRecipientStmt != null) findRecipientStmt.close();
            if (deductStmt != null) deductStmt.close();
            if (addStmt != null) addStmt.close();
            if (recordTransactionStmt != null) recordTransactionStmt.close();
            if (conn != null) conn.close();
        }
    }
	
}
