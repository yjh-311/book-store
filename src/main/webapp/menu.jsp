<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="bucket.bucketDAO"%><%@ page import="bucket.bucket"%>
<!DOCTYPE html>
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-KyZXEAg3QhqLMpG8r+8fhAXLRk2vvoC2f3B09zVXn8CA5QIVfZOJ3BCsw2P0p/We" crossorigin="anonymous">

<meta charset="UTF-8">
<title>메뉴</title>
</head>
<body>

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
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<div class="container px-4 px-lg-5">
			<a class="navbar-brand" href="#!">LiDeXeR</a>
			<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="navbarSupportedContent">
				<ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-4">

					<li class="nav-item"><a class="nav-link active" aria-current="page" href="./welcome.jsp">홈</a></li>
					<%
					if (userID != null && !userID.equals("root"))
					{
					%>
					<li class="nav-item"><a class="nav-link" href="./user_order_search.do?id=<%=userID%>">구매 기록</a></li>
					<%
					}
					%>
					<%
					if (seller != -1 && seller == 1)
					{
					%>
					<!-- <li class="nav-item"><a href="./admin_page.jsp" class="nav-link link-dark px-2">관리자 페이지</a></li> -->
					<li class="nav-item"><a href="./admin_book.do" class="nav-link link-dark px-2">도서 관리</a></li>
					<li class="nav-item"><a href="./order_view.do" class="nav-link link-dark px-2">주문 현황</a></li>
					<li class="nav-item"><a href="./admin_user.do" class="nav-link link-dark px-2">유저 관리</a></li>
					<%
					}
					%>
				</ul>

				<%
				if (userID == null)
				{
				%>

				<div class="nav-item dropdown">
					<a class="nav-link dropdown-toggle" id="navbarDropdown" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">login</a>
					<ul class="dropdown-menu" aria-labelledby="navbarDropdown">
						<li><a href="login.do" class="nav-link link-dark px-2">Login</a></li>
						<li><a href="join.do" class="nav-link link-dark px-2">Sign up</a></li>
					</ul>
				</div>
				<%
				}
				else
				{
				%>
				<div class="nav-item dropdown">
					<a class="nav-link dropdown-toggle" id="navbarDropdown" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false"><%=userID%>님
					</a>
					<ul class="dropdown-menu" aria-labelledby="navbarDropdown">
						<li><a href="logout.do" class="nav-link link-dark px-2">로그아웃</a></li>
					</ul>
				</div>
				<%
				if (seller != -1 && seller != 1)
				{
				%>
				<form class="d-flex" action="bucket.do">
					<button class="btn btn-outline-dark" type="submit">
						<i class="bi-cart-fill me-1"></i> Cart
						<span class="badge bg-dark text-white ms-1 rounded-pill"><%=new bucketDAO().getCount(userID)%></span>
					</button>
				</form>
				<%
				}
				%>
				<%
				}
				%>
			</div>
		</div>
	</nav>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/js/bootstrap.bundle.min.js" integrity="sha384-U1DAWAznBHeqEIlVSCgzq+c9gqGAJn5c/t99JyeKa9xxaYpSvHU5awsuZVVFIhvj" crossorigin="anonymous"></script>
</body>
</html>
