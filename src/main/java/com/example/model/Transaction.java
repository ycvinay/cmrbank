package com.example.model;

import java.sql.Timestamp;

public class Transaction {
    private int transactionId;
    private int userId;
    private String transactionType;
    private double amount;
    private Timestamp timestamp;
//    private double userBalance;

    // Getters and Setters
    public int getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(int transactionId) {
        this.transactionId = transactionId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getTransactionType() {
        return transactionType;
    }

    public void setTransactionType(String transactionType) {
        this.transactionType = transactionType;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public Timestamp getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(Timestamp timestamp) {
        this.timestamp = timestamp;
    }

//    public double getUserBalance() {
//        return userBalance;
//    }
//
//    public void setUserBalance(double userBalance) {
//        this.userBalance = userBalance;
//    }
}
