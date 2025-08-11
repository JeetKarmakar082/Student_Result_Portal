package com.portal.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.portal.utils.DBConnection;

public class StudentServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");

		try {
			Connection con = DBConnection.getConnection();

			if ("add".equals(action)) {
				String name = request.getParameter("name");
				int marks = Integer.parseInt(request.getParameter("marks"));
				String grade = (marks >= 90) ? "A" : (marks >= 75) ? "B" : (marks >= 50) ? "C" : "F";

				PreparedStatement ps = con
						.prepareStatement("INSERT INTO students (name, marks, grade) VALUES (?, ?, ?)");
				ps.setString(1, name);
				ps.setInt(2, marks);
				ps.setString(3, grade);
				ps.executeUpdate();
			}
			response.sendRedirect("Dashboard.jsp");

		} catch (Exception e) {
			e.printStackTrace();
			RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/error.jsp");
			dispatcher.forward(request, response);
//			response.sendRedirect("Error.jsp");
		}
	}
}