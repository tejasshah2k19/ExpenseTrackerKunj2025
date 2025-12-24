<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<form action="CalcServlet2">
		No.1   : <input type="text" name="n1"/><br><Br>
		No.2   : <input type="text" name="n2"/><br><Br>
		Choice :  <select name="choice">
						<option value="-1">--Select Your Operation---</option>
				  		<option value="add">Addition</option>
				  		<option value="sub">Subtraction</option>
				  		<option value="mul">Multiplication</option>
				  		<option value="div">Division</option>

				  </select><br><Br>
				  
				  <input type="submit" value="Submit"/>
	</form>
</body>
</html>