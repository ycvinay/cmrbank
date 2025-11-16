package com.example.controller;

import com.example.dao.TransactionDAO;
import com.example.model.Transaction;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

//@WebServlet("/transactionHistoryServlet")
public class TransactionHistoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        TransactionDAO transactionDAO = new TransactionDAO();
        int userId = (int) session.getAttribute("userId");
        List<Transaction> transactionHistory = transactionDAO.getAllTransactions(userId);
        if (transactionHistory != null) {
            session.setAttribute("transactionHistory", transactionHistory);
            request.getRequestDispatcher("transactionHistory.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "No transaction history found.");
            request.getRequestDispatcher("transactionHistory.jsp").forward(request, response);
        }
        
    }
}
