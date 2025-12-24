<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
		int ans = (int)(request.getAttribute("ANS"));
		int n1 = (int)(request.getAttribute("n1"));
		int n2 = (int)(request.getAttribute("n2"));
		String choice = (String)request.getAttribute("choice");

	%>
	n1 => <%=n1 %><br>
	n2 => <%=n2 %><br>
	Choice => <%=choice %><br>  
  	Ans => <%=ans %><br>
</body>
</html>