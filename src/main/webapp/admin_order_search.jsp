<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="include.jsp"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%@ include file="admin_menu.jsp"%>
	<div class="p-4 p-md-5 mb-4 text-white rounded bg-dark">
		<div class="col-md-6 px-0">
			<h1 class="display-4 fst-italic">유저 주문 기록 조회</h1>
			<p class="lead my-3">Welcome to Web Market</p>
		</div>
	</div>

	<table class="table table-striped" style="text-align: center; border: 1px solid #dddddd">
		<thead>
			<tr>
				<th style="background-color: #eeeeee; text-align: center; width: 100px; border-right: solid 1px lightgray;">주문 번호</th>
				<th style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;">도서 제목</th>
				<th style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;">아이디</th>
				<th style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;">주문 일시</th>
				<th style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;">결제방법</th>
				<th style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;">주문 금액</th>
				<th style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;">배송 상태</th>
		</thead>
		<tbody>

			<!-- 리스트 생성 -->
			<%
			orderDAO UserDAO = new orderDAO();
			ArrayList<order> list = UserDAO.getOrderViewList(request.getParameter("id"));

			for (int i = 0; i < list.size(); i++)
			{
			%>
			<tr style="vertical-align: middle;">
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getOrder_no()%></td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getPd_name()%></td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getUser_id()%></td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getOrder_date()%></td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getPay_type()%></td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getsum_price()%></td>
				<td style="border-right: solid 1px lightgray;">
					<div class="dropdown">
						<button class="btn btn-secondary dropdown-toggle" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false" style="width: 100%;"><%=list.get(i).getOrder_status()%></button>
						<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
							<li><a class="dropdown-item" href="update_orderAction.do?no=<%=list.get(i).getOrder_no()%>&status=배송 준비&id=<%=list.get(i).getUser_id()%>">배송 준비</a></li>
							<li><a class="dropdown-item" href="update_orderAction.do?no=<%=list.get(i).getOrder_no()%>&status=배송 중&id=<%=list.get(i).getUser_id()%>">배송 중</a></li>
							<li><a class="dropdown-item" href="update_orderAction.do?no=<%=list.get(i).getOrder_no()%>&status=배송 완료&id=<%=list.get(i).getUser_id()%>">배송 완료</a></li>
						</ul>
					</div>
				</td>
			</tr>
			<%
			}
			%>


		</tbody>
	</table>

	<%@ include file="goBack.jsp"%>
</body>
</html>