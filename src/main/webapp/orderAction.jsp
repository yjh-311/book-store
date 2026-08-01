<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="order.orderDAO"%>
<%@ page import="pdc.pdcDAO"%>
<%@ page import="pdc.pdc"%>
<%@ page import="user.UserDAO"%>
<%@ page import="user.User"%>
<%@ page import="bucket.bucketDAO"%>
<%@ page import="bucket.bucket"%>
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
		if (session.getAttribute("userID") != null) {
			userID = (String) session.getAttribute("userID");
		}
		
		int seller = -1;
		if (session.getAttribute("seller") != null) {
			seller = (int) session.getAttribute("seller");
		}
		
		String user_name = null;
		if (session.getAttribute("user_name") != null) {
			user_name = (String) session.getAttribute("user_name");
		}
		int pageNumber = 1;
		if(request.getParameter("pageNumber") != null)
		{
			pageNumber = Integer.parseInt(request.getParameter("pageNumber"));
		}
		%>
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

		{
			int no = Integer.parseInt(request.getParameter("no"));
			orderDAO bbsDAO = new orderDAO();
			UserDAO userDAO = new UserDAO();
			bucketDAO bucketDAO = new bucketDAO();
			pdc pdc = new pdcDAO().getPdc(no);
			
			String pd_name = request.getParameter("pd_name");
			int pd_count = Integer.parseInt(request.getParameter("pd_count"));
			String user_name1 = userDAO.getUserName(userID);
			String phone_number = request.getParameter("phone_number");
			String address = request.getParameter("address");
			String address_v = request.getParameter("address_v");
			int sum_price = Integer.parseInt(request.getParameter("sum_price"));
			String pay_type = request.getParameter("flexRadioDefault");
			//String order_status = request.getParameter("order_status");
			
			
			int result = bbsDAO.write(pd_name, pd_count, user_name1, phone_number, address, address_v, sum_price, pay_type, "배송 준비", userID);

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
				if(Integer.parseInt(request.getParameter("bc_no")) != 0)
				bucketDAO.delete(Integer.parseInt(request.getParameter("bc_no")));
				script.println("<script>");
				script.println("location.href = 'welcome.jsp'");
				script.println("</script>");
			}
		}

	}
	%>
</body>
</html>