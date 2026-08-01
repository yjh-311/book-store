<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.io.PrintWriter"%>
<%@ page import="user.UserDAO"%>
<%@ page import="user.User"%>
<%@ page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>

<!DOCTYPE html>
<html>
<head>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-KyZXEAg3QhqLMpG8r+8fhAXLRk2vvoC2f3B09zVXn8CA5QIVfZOJ3BCsw2P0p/We"
	crossorigin="anonymous">
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<jsp:include page="admin_menu.jsp"></jsp:include>
	<div class="p-4 p-md-5 mb-4 text-white rounded bg-dark">
		<div class="col-md-6 px-0">
			<h1 class="display-4 fst-italic">유저 관리</h1>
			<p class="lead my-3">Welcome to Web Market</p>
		</div>
	</div>
	<%
	String userID = null;
	if (session.getAttribute("userID") != null)
	{
		userID = (String) session.getAttribute("userID");
	}

	int seller = -1;
	if (session.getAttribute("seller") != null)
	{
		seller = (int) session.getAttribute("seller");
	}

	String user_name = null;
	if (session.getAttribute("user_name") != null)
	{
		user_name = (String) session.getAttribute("user_name");
	}
	int pageNumber = 1;
	if (request.getParameter("pageNumber") != null)
	{
		pageNumber = Integer.parseInt(request.getParameter("pageNumber"));
	}
	%>



<%@ include file="goBack.jsp" %>
	<table class="table table-striped"
		style="text-align: center; border: 1px solid #dddddd">
		<thead>
			<tr>
				<th
					style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;">아이디</th>
				<th
					style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;">닉네임</th>
				<th
					style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;"></th>
		</thead>
		<tbody>

			<!-- 리스트 생성 -->
			<%
			UserDAO UserDAO = new UserDAO();
			ArrayList<User> list = UserDAO.getList(pageNumber);

			for (int i = 0; i < list.size(); i++)
			{
			%>
			<tr style="vertical-align: middle;">
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getUser_id()%></td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getUser_name()%></td>
				<td style="border-right: solid 1px lightgray; width: 180px;"><a
					href="admin_order_search.do?id=<%= list.get(i).getUser_id() %>" class="btn btn-dark" style="width: 150px;">조회</a></td>
			</tr>
			<%
			}
			%>


		</tbody>
	</table>
	<div>
		<ul class="pagination"
			style="list-style: none; display: flex; justify-content: center;">
			<%
			List<Integer> pageList = UserDAO.getPageList(UserDAO.getListCount());
			int j = pageNumber - 4;
			if (j < 0 || j == 0) j = 1;
			for (int i = 1; i <= 9; i++)
			{
				if (j <= pageList.size())
				{
			%>
			<%
			if (j == pageNumber)
			{
			%>
			<li
				style="margin-right: 10px; display: inline-block;"><a class="btn btn-dark"
				href="admin_book.do?pageNumber=<%=j%>" style="color: white; text-decoration: none;"><%=j%></a></li>
			<%
			} else {
			%>
			<li
				style="margin-right: 10px; display: inline-block;"><a class="btn btn-outline-dark mt-auto"
				href="admin_book.do?pageNumber=<%=j%>" style="text-decoration: none;"><%=j%></a></li>
			<%
			}
			j++;
			}
			}
			%>
		</ul>
	</div>

</body>
</html>