<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="bucket.bucketDAO"%>
<%@ page import="java.io.PrintWriter"%>
<%
request.setCharacterEncoding("UTF-8");
%>


<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>JSP 게시판 웹 사이트</title>
</head>
<body>
	<%
	
	String userID = null;
	if (session.getAttribute("userID") != null)
	{
		userID = session.getAttribute("userID") + "";
	}

	if (userID == null)
	{
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("alert('로그인을 하세요.')");
		script.println("location.href = 'login.jsp'");
		script.println("</script>");
	}
	else
	{

		{
			bucketDAO bbsDAO = new bucketDAO();

			int no = Integer.parseInt(request.getParameter("pd_no"));
			int count = Integer.parseInt(request.getParameter("pd_count"));
			int total = Integer.parseInt(request.getParameter("total"));

			int result = bbsDAO.write(userID, no, count, total);

			if (result == -1)
			{
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("alert('글쓰기에 실패했습니다.')");
		script.println("history.back()");
		script.println("</script>");
			}
			else
			{
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("location.href = 'welcome.jsp'");
		script.println("</script>");
			}
		}

	}
	%>
</body>
</html>