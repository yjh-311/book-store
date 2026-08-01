<%@page import="java.io.PrintWriter"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
</head>
<body>
	<%
		session.invalidate();
		PrintWriter script = response.getWriter();
		script.println("<script>"); script.println("alert('로그아웃되었습니다.')");
		script.println("</script>");
	%>
	<script>
		location.href = 'welcome.jsp';
	</script>
</body>
</html>