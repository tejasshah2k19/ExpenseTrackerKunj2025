package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.time.LocalDate;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bean.UserBean;
import com.dao.UserDao;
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

		UserBean userBean = new UserBean();

		// validation
		boolean isError = false; // no error

		if (firstName == null || firstName.trim().length() == 0) {
			isError = true;
			request.setAttribute("firstNameError", "Please Enter First Name");
		} else {
			userBean.setFirstName(firstName);
		}

		if (lastName == null || lastName.isEmpty()) {
			isError = true;
			request.setAttribute("lastNameError", "Please Enter Last Name");
		} else {
			userBean.setLastName(lastName);
		}

		if (email == null || email.isEmpty()) {
			isError = true;
			request.setAttribute("emailError", "Please Enter Email");
		} else {
			userBean.setEmail(email);
		}

		if (password == null || password.isEmpty()) {
			isError = true;
			request.setAttribute("passwordError", "Please Enter Password");
		} else {
			userBean.setPassword(password);
		}

		if (isError) {
			// go back
			request.setAttribute("userBean", userBean);
			RequestDispatcher rd = request.getRequestDispatcher("Signup.jsp");
			rd.forward(request, response);
		} else {

			String role = "USER";
			Date createdAt = Date.valueOf(LocalDate.now());
			boolean active = true;

			userBean.setGender(gender);
			userBean.setBornYear(bornYear);
			userBean.setActive(active);
			userBean.setCreatedAt(createdAt);
			userBean.setRole(role);

			UserDao userDao = new UserDao();
			userDao.addUser(userBean);
			response.sendRedirect("Login.jsp");
		}
	}
}
