<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-KyZXEAg3QhqLMpG8r+8fhAXLRk2vvoC2f3B09zVXn8CA5QIVfZOJ3BCsw2P0p/We"
	crossorigin="anonymous">

<meta charset="UTF-8">
<title>메뉴</title>
</head>
<body>

	<%-- <%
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
	if (request.getParameter("pageNumber") != null) {
		pageNumber = Integer.parseInt(request.getParameter("pageNumber"));
	}
	%>

	<nav class="py-2 bg-light border-bottom">
		<div class="container d-flex flex-wrap">
			<ul class="nav me-auto">
				<li class="nav-item"><a href="./welcome.jsp"
					class="nav-link link-dark px-2">Book List</a></li>
				<li class="nav-item"><a href="./admin_book.jsp"
					class="nav-link link-dark px-2">도서 관리</a></li>
				<li class="nav-item"><a href="./order_view.jsp"
					class="nav-link link-dark px-2">주문 현황</a></li>
				<li class="nav-item"><a href="./admin_user.jsp"
					class="nav-link link-dark px-2">유저 관리</a></li>
			</ul>
			<ul class="nav">
				<li class="nav-item"><p class="nav-link link-dark px-2"><%=userID%>님
					</p></li>
				<li class="nav-item"><a href="logout.jsp"
					class="nav-link link-dark px-2">로그아웃</a></li>
			</ul>
		</div>
	</nav>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-U1DAWAznBHeqEIlVSCgzq+c9gqGAJn5c/t99JyeKa9xxaYpSvHU5awsuZVVFIhvj"
		crossorigin="anonymous"></script> --%>
		<%@ include file="menu.jsp" %>
</body>
</html>
