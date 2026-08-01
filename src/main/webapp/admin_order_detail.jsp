<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="include.jsp"%>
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
<%@ include file="admin_menu.jsp" %>
<div class="p-4 p-md-5 mb-4 text-white rounded bg-dark">
		<div class="col-md-6 px-0">
			<h1 class="display-4 fst-italic">주문 상세 보기</h1>
			<p class="lead my-3">Welcome to Web Market</p>
		</div>
	</div>
	<%
	orderDAO dao = new orderDAO();
	order list = dao.getList(Integer.parseInt(request.getParameter("id")));
	%>

	<table style="width: 100%; text-align: center;">
		<thead>
			<tr>
				<th
					style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;"><h3>주문
					상세</th>
		</thead>
		<tr>
			<td><h3>주문 일시:<%=list.getOrder_date()%></td>
		</tr>
		<tr>
			<td><h3>주문 번호:<%=list.getOrder_no()%></td>
		</tr>
		
		<tr>
			<td><h3>아이디:<%=list.getUser_id()%></td>
		</tr>

		<tr>

			<td><h3>도서 이름:<%=list.getPd_name()%></td>
		</tr>

		<tr>

			<td><h3>수량:<%=list.getPd_count()%>권
			</td>
		</tr>

		<tr>

			<td><h3>금액:<%=list.getsum_price()%>원
			</td>
		</tr>

		<tr>

			<td><h3>주문자 이름:<%=list.getUser_name()%></td>
		<tr>

			<td><h3>전화번호:<%=list.getPhone_number()%></td>
		</tr>

		<tr>

			<td><h3>주소:<%=list.getAddress()%></td>
		</tr>

		<tr>

			<td><h3>상세 주소:<%=list.getAddress_v()%></td>
		</tr>

		<tr>

			<td><h3>결제 방법:<%=list.getPay_type()%></td>
		</tr>

		<tr>

			<td><h3>배송 상태:<%=list.getOrder_status()%></td>
		</tr>
	</table>
	<%@ include file="goBack.jsp" %>
</body>
</html>