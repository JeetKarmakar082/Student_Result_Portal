package com.portal.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.portal.utils.DBConnection;


@WebServlet("/addStudent")
public class AddStudentServlet extends HttpServlet {
	 private static final long serialVersionUID = 1L;

	    protected void doPost(HttpServletRequest request, HttpServletResponse response)
	            throws ServletException, IOException {

	        String name = request.getParameter("name");
	        String marksStr = request.getParameter("marks");
	        String grade = request.getParameter("grade");

	        try {
	            int marks = Integer.parseInt(marksStr);
	            Connection con = DBConnection.getConnection();
	            String sql = "INSERT INTO Student (name, marks, grade) VALUES (?, ?, ?)";
	            PreparedStatement pst = con.prepareStatement(sql);
	            pst.setString(1, name);
	            pst.setInt(2, marks);
	            pst.setString(3, grade);

	            pst.executeUpdate();
	            con.close();

	            // Redirect back to dashboard
	            response.sendRedirect("Dashboard.jsp");

	        } catch (Exception e) {
	            e.printStackTrace();
	            response.getWriter().println("Error adding student: " + e.getMessage());
	        }
	    }

}
