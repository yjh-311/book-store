<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="user.UserDAO" %>
<%@ page import="user.User" %>
<%@ page import="java.io.PrintWriter" %>
<% request.setCharacterEncoding("UTF-8"); %>

<jsp:useBean id="user" class="user.User" scope="page" />
<jsp:setProperty name="user" property="user_id" />
<jsp:setProperty name="user" property="user_pwd" />
<jsp:setProperty name="user" property="user_name" />

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>JSP 게시판 웹 사이트</title>
</head>
<body>
<%
PrintWriter script = response.getWriter();


		String userID = null;
		if(session.getAttribute("userID") != null)
		{
			userID = session.getAttribute("userID") + "";
		}
		if(userID != null)
		{
			//PrintWriter script = response.getWriter();
			script.println("<script>");
			script.println("alert('이미 로그인이 되어있습니다.')");
			script.println("location.href = 'welcome.jsp'");
			script.println("</script>");
		}
	
		if(user.getUser_id() == null || user.getUser_name() == null || user.getUser_pwd() == null)
		{
			//PrintWriter script = response.getWriter();
			script.println("<script>");
			script.println("alert('입력이 되지 않은 사항이 있습니다.')");
			script.println("history.back()");
			script.println("</script>");
		}else
		{
			UserDAO userDAO = new UserDAO();
			int result = userDAO.join(user);

			if (result == -1) 
			{
				//PrintWriter script = response.getWriter();
				script.println("<script>");
				script.println("alert('이미 존재하는 아이디 입니다.')");
				script.println("history.back()");
				script.println("</script>");
			} 
			else
			{
				session.setAttribute("userID", user.getUser_id());
				//PrintWriter script = response.getWriter();
				script.println("<script>");
				script.println("location.href = 'welcome.jsp'");
				script.println("</script>");
			}	
		}
	%>
</body>
</html>