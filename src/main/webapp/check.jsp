<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="user.UserDAO" %>
<%@ page import="java.io.PrintWriter" %>
<% request.setCharacterEncoding("UTF-8"); %>

<jsp:useBean id="user" class="user.User" scope="page" />
<jsp:setProperty name="user" property="user_id" />
<jsp:setProperty name="user" property="user_pwd" />

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>JSP 게시판 웹 사이트</title>
</head>
<body>
	<%
			UserDAO userDAO = new UserDAO();
			int result = userDAO.check(request.getParameter("input_text"));

			if(result == 1)
			{
				PrintWriter script = response.getWriter();
				script.println("<script>");
				script.println("alert('사용이 불가능한 아이디 입니다.')");
				script.println("history.back()");
				script.println("</script>");
			}else
			{
				PrintWriter script = response.getWriter();
				script.println("<script>");
				script.println("alert('사용 가능한 아이디 입니다.')");
				script.println("history.back()");
				script.println("</script>");
			}
	%>
</body>
</html>