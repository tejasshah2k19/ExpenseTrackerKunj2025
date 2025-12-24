package com.controller;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CalcServlet") // url
public class CalcServlet extends HttpServlet { // servlet

	public void service(HttpServletRequest request, HttpServletResponse response)throws IOException {
		System.out.println("addition done=>");

		Integer n1 = Integer.parseInt(request.getParameter("n1"));
		Integer n2 = Integer.parseInt(request.getParameter("n2"));
//		
		// String -> int -> core java ? Wrapper class

//		String n1 = request.getParameter("n1");
//		String n2 = request.getParameter("n2");
//		
		System.out.println(n1);
		System.out.println(n2);
		System.out.println(n1 + n2);

		// output ->html -> servlet

		response.setContentType("text/html");
		
		PrintWriter out = response.getWriter();

		out.print("<html>");
		out.print("<body>");

		out.print("addition => "+(n1+n2));
		
		
		out.print("</body>");
		out.print("</html>");   
		
	}

}











