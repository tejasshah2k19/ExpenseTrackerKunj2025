package com.filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;

@WebFilter("/AddProductServlet")
public class AddProductFilter implements Filter {

	@Override
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
			throws IOException, ServletException {
		System.out.println("AddProductFilter called...");

		// float x = 12.12f;
//		int y = (int)x; 

		HttpServletRequest req = (HttpServletRequest) request;
		// validation
		// read
		String productName = req.getParameter("productName");
		String price = req.getParameter("price");
		String qty = req.getParameter("qty");

		boolean isError = false;

		if (productName == null || productName.trim().length() == 0) {
			isError = true;
			req.setAttribute("productNameError", "Please Enter ProductName");
		}

		if (isError == true) {
//			RequestDispatcher rd  = req.getRequestDispatcher("AddProduct.jsp");
//			rd.forward(req, response);
//			
			req.getRequestDispatcher("AddProduct.jsp").forward(req, response);
		} else {
			// go ahead
			chain.doFilter(request, response);// go ahead -> next
		}
	}
}
