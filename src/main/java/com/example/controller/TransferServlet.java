package com.example.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.example.dao.TransactionDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class TransferServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private TransactionDAO transactionDAO;
	
	@Override
	public void init() throws ServletException {
		transactionDAO = new TransactionDAO();
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException{
		
		HttpSession session = req.getSession(false);
		
		int senderId = (int) session.getAttribute("userId");
		
		String recipientPhoneNo = req.getParameter("phoneNumber");
		double amount = Double.parseDouble(req.getParameter("amount"));
		
		try {
			boolean success = transactionDAO.transferMoney(senderId, recipientPhoneNo, amount);
			if (success) {
				session.setAttribute("successMessage","₹" + amount+ " Transfered successfully!");
                resp.sendRedirect("home.jsp");
			} else {
				req.setAttribute("errorMessage", "Transfer failed! Please check the recipient's phone number and your balance.");
                req.getRequestDispatcher("transfer.jsp").forward(req, resp);
			}
		} catch (SQLException e) {
            // Handle SQL exceptions
            e.printStackTrace();
            req.setAttribute("error", "An unexpected error occurred. Please try again.");
            req.getRequestDispatcher("transfer.jsp").forward(req, resp);
        }
		
		

	}
}