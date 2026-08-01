<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="include.jsp"%>
<%@ page import="java.text.DecimalFormat"%>
<%
DecimalFormat df = new DecimalFormat("#,###");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%@ include file="menu.jsp"%>


	<table class="table table-striped" style="text-align: center; border: 1px solid #dddddd">
		<thead>
			<tr>
				<th style="background-color: #eeeeee; text-align: center; width: 100px; border-right: solid 1px lightgray;">주문 번호</th>
				<th style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;">도서 제목</th>
				<th style="background-color: #eeeeee; text-align: center; border-right: solid 1px lightgray;">주문 수량</th>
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
			if (list.size() != 0)
			{
				for (int i = 0; i < list.size(); i++)
				{
			%>
			<tr style="vertical-align: middle;">
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getOrder_no()%></td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getPd_name()%></td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getPd_count()%>권
				</td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getOrder_date()%></td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getPay_type()%></td>
				<td style="border-right: solid 1px lightgray;"><%=df.format(list.get(i).getsum_price())%>원
				</td>
				<td style="border-right: solid 1px lightgray;"><%=list.get(i).getOrder_status()%></td>
			</tr>
			<%
			}
			}
			else
			{
			%>
			<tr style="vertical-align: middle;">
				<td colspan="7" style="border-right: solid 1px lightgray;">주문 정보가 없습니다.</td>
			</tr>
			<%
			}
			%>
		</tbody>
	</table>

	<%@ include file="goBack.jsp"%>
</body>
</html>