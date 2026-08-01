<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ page import="pdc.pdcDAO"%>
<%@ page import="pdc.pdc"%>
<%@ page import="bucket.bucketDAO"%>
<%@ page import="bucket.bucket"%>
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-KyZXEAg3QhqLMpG8r+8fhAXLRk2vvoC2f3B09zVXn8CA5QIVfZOJ3BCsw2P0p/We" crossorigin="anonymous">
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%@ include file="menu.jsp"%>
	<%
	pdc pdc = new pdcDAO().getPdc(Integer.parseInt(request.getParameter("no")));
	bucket bucket = new bucketDAO().getbucket(Integer.parseInt(request.getParameter("no")));
	%>
	<!-- <form action="orderAction.jsp" style="margin: 10px;"> -->
	<form action="orderAction.do" style="margin: 10px;">
		<input type="hidden" value="<%=request.getParameter("no")%>" name="no">
		<input type="hidden" value="<%=pdc.getPd_name()%>" name="pd_name">
		
		<%if(bucket != null){%>
		<input type="hidden" value="<%=bucket.getPd_count()%>" name="pd_count">
		<%}else {%>
		<input type="hidden" value="<%=request.getParameter("pd_count")%>" name="pd_count">
		<%} %>
		
		<input type="hidden" value="<%=request.getParameter("price").replace(",", "")%>" name="sum_price">
		<input type="hidden" value="<%=request.getParameter("bc_no")%>" name="bc_no">


		<h1>주문 정보</h1>
		<hr>
		<input type="text" placeholder="이름">
		<br> <br>
		<input type="text" placeholder="휴대폰 번호" name="phone_number">
		<br> <br>
		<input type="text" placeholder="주소" name="address">
		<br> <br>
		<input type="text" placeholder="상세주소" name="address_v">
		<br> <br>
		<h1>결제</h1>
		<hr>
		신용카드<br>
		<div>
			<input class="form-check-input" type="radio" name="flexRadioDefault" id="flexRadioDefault1" value="신용카드" checked="checked">
			<label class="form-check-label" for="flexRadioDefault1"> 신용카드 </label>
			<input class="form-check-input" type="radio" name="flexRadioDefault" id="flexRadioDefault2" value="체크카드">
			<label class="form-check-label" for="flexRadioDefault2"> 체크카드</label>
		</div>
		기타<br>
		<input class="form-check-input" type="radio" name="flexRadioDefault" id="flexRadioDefault3" value="휴대폰">
		<label class="form-check-label" for="flexRadioDefault3"> 휴대폰 </label>
		<input class="form-check-input" type="radio" name="flexRadioDefault" id="flexRadioDefault4" value="카카오페이">
		<label class="form-check-label" for="flexRadioDefault4"> 카카오페이 </label>
		<hr>
		<div style="float: right;">
			<h1>
				금액 :
				<%=request.getParameter("price")%>원
			</h1>
			<input class="btn btn-primary" type="submit" value="결제" style="width: 100%;">
		</div>
	</form>
</body>
</html>