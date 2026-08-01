<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="order.orderDAO"%>
<%@ page import="pdc.pdcDAO"%>
<%@ page import="pdc.pdc"%>
<%@ page import="user.UserDAO"%>
<%@ page import="user.User"%>
<%@ page import="bucket.bucketDAO"%>
<%@ page import="bucket.bucket"%>
<%@ page import="java.io.PrintWriter"%>
<%@ page import="bucket.bucketDAO"%>
<%@ page import="bucket.bucket"%>
<%@ page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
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
	<%@ include file="menu.jsp"%>

	<%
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
		bucketDAO pdcDAO = new bucketDAO();
		ArrayList<bucket> list = pdcDAO.getbuyList(userID);

		for (int i = 0; i < list.size(); i++)
		{
			orderDAO bbsDAO = new orderDAO();
			UserDAO userDAO = new UserDAO();
			bucketDAO bucketDAO = new bucketDAO();
			pdcDAO pdc = new pdcDAO();

			String pd_name = pdc.getName(list.get(i).getPd_no());
			int pd_count = list.get(i).getPd_count();
			String user_name1 = userDAO.getUserName(userID);
			String phone_number = request.getParameter("phone_number");
			String address = request.getParameter("address");
			String address_v = request.getParameter("address_v");
			int sum_price = list.get(i).getSum_price();
			//String pay_type = request.getParameter("pay_type");
			//String order_status = request.getParameter("order_status");

			int result = bbsDAO.write(pd_name, pd_count, user_name1, phone_number, address, address_v, sum_price, "신용카드", "준비중", userID);

			if (result != -1)
			{
		bucketDAO.delete(list.get(i).getNo());
			}

		}
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("location.href = 'welcome.jsp'");
		script.println("</script>");
	}
	%>
</body>
</html>