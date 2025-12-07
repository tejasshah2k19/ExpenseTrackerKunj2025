package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.time.LocalDate;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.util.DbConnection;

@WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet {

	protected void service(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String firstName = request.getParameter("firstName");
		String lastName = request.getParameter("lastName");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String gender = request.getParameter("gender");
		String bornYear = request.getParameter("bornYear");

		// validation

		String role = "USER";
		Date createdAt = Date.valueOf(LocalDate.now());
		boolean active = true;
		// insert

		try {
			// db connection
			Connection con = DbConnection.getConnection();
			PreparedStatement pstmt = con.prepareStatement(
					"insert into users (firstName,lastName,email,password,role,active,bornYear,createdAt,gender) values (?,?,?,?,?,?,?,?,?)");

			pstmt.setString(1, firstName);
			pstmt.setString(2, lastName);
			pstmt.setString(3, email);
			pstmt.setString(4, password);
			pstmt.setString(5, role);
			pstmt.setBoolean(6, active);
			pstmt.setString(7, bornYear);
			pstmt.setDate(8, createdAt);
			pstmt.setString(9, gender);

			pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
		response.sendRedirect("Login.jsp");
	}
}
