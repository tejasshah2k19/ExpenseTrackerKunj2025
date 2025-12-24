package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.util.DbConnection;
import com.util.Validators;

@WebServlet("/StudentSignupController")
public class StudentSignupController extends HttpServlet {

	protected void service(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String firstName = request.getParameter("firstName");
		String lastName = request.getParameter("lastName");
		String email = request.getParameter("email");
		String password = request.getParameter("password");

		String alphaRegEx = "[a-zA-Z]+";

		String emailRegEx = "[a-zA-Z0-9]+@[a-zA-Z]+\\.[a-zA-Z]{2,4}";

		boolean isError = false;

		if (firstName == null || firstName.trim().length() == 0) {
			request.setAttribute("firstNameError", "Please Enter FirstName");
			isError = true;
		} else if (Validators.isAlpha(firstName) == false) {
			request.setAttribute("firstNameError", "Please Enter Valid FirstName");
			isError = true;
		} else {
			request.setAttribute("firstNameValue", firstName);

		}

		if (lastName == null || lastName.trim().length() == 0) {
			request.setAttribute("lastNameError", "Please Enter LastName");
			isError = true;
		} else {
			request.setAttribute("lastNameValue", lastName);
		}

		if (email == null || email.trim().length() == 0) {
			request.setAttribute("emailError", "Please Enter Email");
			isError = true;
		} else {
			request.setAttribute("emailValue", email);
		}

		if (password == null || password.trim().length() == 0) {
			request.setAttribute("passwordError", "Please Enter Password");
			isError = true;
		} else {
			request.setAttribute("passwordValue", password);
		}

		//
		if (isError == true) {
			RequestDispatcher rd = request.getRequestDispatcher("StudentSignup.jsp");
			rd.forward(request, response);
		} else {

			try {
				// db insert
				Connection con = DbConnection.getConnection();

				// query -> PreparedStatement -> any query
				String insertQuery = "insert into users (firstName,lastName,email,password) values (?,?,?,?)";

				PreparedStatement pstmt = con.prepareStatement(insertQuery);// compile , parse , optimizing -> cache v3

				pstmt.setString(1, firstName);
				pstmt.setString(2, lastName);
				pstmt.setString(3, email);
				pstmt.setString(4, password);
				int count = pstmt.executeUpdate(); // insert delet update
				System.out.println(count + " record inserted");

			} catch (Exception e) {
				e.printStackTrace();
			}

			RequestDispatcher rd = request.getRequestDispatcher("StudentData.jsp");
			rd.forward(request, response);
		}

	}
}
