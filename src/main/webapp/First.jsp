<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<p>Hi</p>
	<b>Default HTML </b> int a=10;

	<%
		int a = 10;
		Date date = new Date();
		String name = "royal";
	%>
	
	<br> 
	a=<%=a %>
	<br>
	date = <%=date %>
	<Br>
	name = <%=name %>
	


</body>
</html>