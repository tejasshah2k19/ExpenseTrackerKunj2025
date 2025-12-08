package com.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bean.UserBean;
import com.dao.UserDao;

@WebServlet("/authenticate")
public class LoginServlet extends HttpServlet {

	protected void service(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String email = request.getParameter("email");
		String password = request.getParameter("password");

		// validation

		// authentication
		UserDao userDao = new UserDao();
		UserBean userBean = userDao.authenticate(email, password);

		if(userBean == null) {
			request.setAttribute("msg", "Invalid Credentials");
			RequestDispatcher rd = request.getRequestDispatcher("Login.jsp");
			rd.forward(request, response);
		}else {
			HttpSession session = request.getSession(); 
			
			session.setAttribute("user", userBean);
			
			if(userBean.getRole().equals("ADMIN")) {
				//admin page
				response.sendRedirect("AdminDashboard.jsp");
			}else if(userBean.getRole().equals("USER")) {
				//home page
				response.sendRedirect("UserHome.jsp");
			}
		}
		
	}
}
