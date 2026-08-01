<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ page import="pdc.pdcDAO"%>
	<%@ page import="pdc.pdc"%>
<!DOCTYPE html>
<html>
<head>
<link rel="Stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<% pdc pdc = new pdcDAO().getPdc(Integer.parseInt(request.getParameter("id"))); %>
	<jsp:include page="admin_menu.jsp" />
	<div class="p-4 p-md-5 mb-4 text-white rounded bg-dark">
		<div class="col-md-6 px-0">
			<h1 class="display-4 fst-italic">도서 수정</h1>
		</div>
	</div>
	<div class="container">
		<form name="newBook" action="update_book_action.do"
			class="form-horizontal" method="post" encType="multipart/form-data">

			<div class="form-group row">
				<label class="col-sm-2">도서명</label>
				<div class="col-sm-3">
					<input type="text" id="name" name="pd_name" class="form-control" value="<%= pdc.getPd_name() %>">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">가격</label>
				<div class="col-sm-3">
					<input type="text" id="unitPrice" name="pd_price"
						class="form-control" value="<%= pdc.getPd_price() %>">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">저자</label>
				<div class="col-sm-3">
					<input type="text" name="pd_writer" class="form-control" value="<%= pdc.getPd_writer() %>">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">출판사</label>
				<div class="col-sm-3">
					<input type="text" name="pd_com_name" class="form-control" value="<%= pdc.getPd_com_name() %>">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">출판일</label>
				<div class="col-sm-3">
					<input type="text" name="pd_writed_date" class="form-control" value="<%= pdc.getPd_writed_date() %>">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">총페이지 수</label>
				<div class="col-sm-3">
					<input type="text" name="pd_page" class="form-control" value="<%= pdc.getPd_page() %>">
				</div>
			</div>
			<div class="form-group row">
				<label class="col-sm-2">상세정보</label>
				<div class="col-sm-5">
					<textarea name="pd_explane" cols="50" rows="2" class="form-control"
						placeholder="100자 이상 적어주세요" ><%= pdc.getPd_explane() %></textarea>
				</div>
			</div>
			<div class="form-group row">
				<div class="col-sm-offset-2 col-sm-10 ">
					<input type="file" name="fileName">
				</div>
			</div>
			<div class="form-group row">
				<div class="col-sm-offset-2 col-sm-10 ">
					<input type="submit" class="btn btn-primary" value="등록">
				</div>
			</div>
			<input type="hidden" name="id" value="<%= request.getParameter("id") %>">

		</form>
	</div>
</body>
</html>