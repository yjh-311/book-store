<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="order.orderDAO"%>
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
			orderDAO bbsDAO = new orderDAO();

			int order_no = Integer.parseInt(request.getParameter("no"));
			String id = null;
			if(request.getParameter("id") != null)
			{
				id = request.getParameter("id");
			}
			String order_status = request.getParameter("status");

			int result = bbsDAO.update(order_no, order_status);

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

		if (id == null)
		{
			script.println("location.href = 'order_view.jsp'");
		}
		else
		{
			script.println("location.href= \'admin_order_search.jsp?id=" + id + "\'");
		}
		script.println("</script>");
			}
		}

	}
	%>
</body>
</html>