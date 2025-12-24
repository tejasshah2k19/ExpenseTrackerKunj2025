package com.controller;

import java.io.IOException;
import java.net.Authenticator.RequestorType;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CalcServlet2")
public class CalcServlet2 extends HttpServlet {

	protected void service(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// read
		int n1 = Integer.parseInt(request.getParameter("n1"));
		int n2 = Integer.parseInt(request.getParameter("n2"));
		String choice = request.getParameter("choice");

		int ans = 0;
		if (choice == null || choice.equals("-1")) {
			ans = 0;
		} else if (choice.equals("add")) {
			ans = n1 + n2;
		} else if (choice.equals("sub")) {
			ans = n1 - n2;
		} else if (choice.equals("mul")) {
			ans = n1 * n2;
		} else if (choice.equals("div")) {
			ans = n1 / n2;
		}
		
		request.setAttribute("n1", n1);
		request.setAttribute("n2", n2);
		request.setAttribute("choice", choice);
		request.setAttribute("ANS",ans);
		RequestDispatcher rd = request.getRequestDispatcher("OutputCalc.jsp");
		rd.forward(request, response);

	}
}
