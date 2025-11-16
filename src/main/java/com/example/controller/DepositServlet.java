package com.example.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.example.dao.TransactionDAO;

public class DepositServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		
		if(session == null) {
			resp.sendRedirect("login.jsp");
			return;
		}
		
		int userId = (int) session.getAttribute("userId");
		double amount = Double.parseDouble(req.getParameter("amount"));
		
		TransactionDAO transactionDAO = new TransactionDAO();
		boolean success = transactionDAO.depositMoney(userId, amount);
		if (success) {
			session.setAttribute("successMessage", "Successfully deposited ₹"+amount);
	        resp.sendRedirect("home.jsp");
	        
//			resp.sendRedirect("home.jsp?message=deposit successful");
		} else {
			resp.sendRedirect("deposit.jsp?error=An error occured. Pleasde try again");
		}
	}
	
}