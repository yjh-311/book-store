<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.io.PrintWriter"%>
<%@ page import="pdc.pdcDAO"%>
<%@ page import="pdc.pdc"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="java.io.File"%>
<%@ page import="java.util.List"%>
<%@ page import="java.text.DecimalFormat"%>
<% DecimalFormat df = new DecimalFormat("#,###"); %>

<!DOCTYPE html>
<html>
<head>
<style type="text/css">
.btn.btn-outline-primary:hover a {
	color: white; /* 마우스가 올라갔을 때의 텍스트 색 */
}
</style>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-KyZXEAg3QhqLMpG8r+8fhAXLRk2vvoC2f3B09zVXn8CA5QIVfZOJ3BCsw2P0p/We" crossorigin="anonymous">
<meta charset="UTF-8">
<title>welcome</title>
<style>
table {
	border-collapse: collapse; /* 테이블 셀들이 겹치는 테두리 제거 */
	width: 100%; /* 테이블 폭 설정 */
}

td, th {
	border: 1px solid #000; /* 셀 테두리 스타일 및 색상 설정 */
	padding: 8px; /* 셀 안의 내용과 테두리 간격 설정 */
	text-align: left; /* 텍스트 정렬 방식 설정 (left, center, right) */
}
</style>
</head>
<body>
	<%@ include file="menu.jsp"%>
	<div class="p-4 p-md-5 mb-4 text-white rounded bg-dark">
		<div class="col-md-6 px-0">
			<h1 class="display-4 fst-italic">도서 웹 쇼핑몰</h1>
			<p class="lead my-3">Welcome to Web Market</p>
		</div>
	</div>




	<div class="container">
		<div class="row">
			<!-- 리스트 생성 -->



			<%
			pdcDAO pdcDAO = new pdcDAO();
			ArrayList<pdc> list = pdcDAO.getList(pageNumber);

			for (int i = 0; i < list.size(); i++)
			{
			%>

			<div style="display: flex; justify-content: center; align-items: center; margin-bottom: 10px;">
				<!-- 가로 중앙 및 세로 중앙 정렬 설정 -->
				<div style="margin-right: 10px;">
					<%
					String real = "C:\\Users\\유지환\\eclipse-workspace\\.metadata\\.plugins\\org.eclipse.wst.server.core\\tmp1\\wtpwebapps\\ts\\bbsUpload";
					File viewFile = new File(real + "\\" + list.get(i).getPd_name() + "_" + list.get(i).getPd_no() + "사진.jpg");

					if (viewFile.exists())
					{
					%>
					<img src="bbsUpload/<%=list.get(i).getPd_name()%>_<%=list.get(i).getPd_no()%>사진.jpg" width="180px" height="320px" border="2px solid black" style="margin-right: 50px;">
					<%
					}
					else
					{
					%>
					<img
						src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAFsAAAB+CAMAAAB8iZ0uAAAAP1BMVEX///+zs7ONjY34+PiSkpL8/Pzz8/Obm5ufn5+Wlpbo6Ojj4+Pd3d22trbU1NSnp6e9vb3FxcXLy8utra2FhYXng+hpAAACkklEQVRoge3a247jIAwAUGPA3EMI+f9vXZP0MrNJR5G2lVYjo0lUB3riUHAfpuCL+kwrHgp8qhVQH7OV2GKLLbbYYosttthiiy222GKL/QtsipHP2+nZ8kzvsCfECHr13y7OmN5im1BBY+WXlO8iJT0eJXE8Do73Lsqk43iklI8PdmZXTHbYs1nR0SPvGupqZj4a2BUNer6dQey4ADmO2wUbp+qB7YwdsqlP2zQ2FgoIlsa4BbzJfHmBigQF4wV7icjJs5cBMNhn3sSQBrahBTShce823jrXu8fpig3VhWFPsL37qx02e8GZJrPbzSw2hInbpbwhItsJfZyN+m7veTds1NkuRjXHc6Jw0rFdsMMCUHznV94EtU0Jz0GC7gm60+AD6MozwnMCxamFc7GF56j+vVJ+3pekX/bsZwLbt6WvT4b+255PKy++w9p7j817KL4uBr+nDr5qrVnblkc43Srj9LpCXrfNqrXx9h6WdV/O82Gr/2hTzjxeR72fYt5qnNageUfdekf5iNnebJuzPTBndlqN4VIV1wJQV8oj5EEB9bAjcsjpl9ARuUQNexrX8hVb08hq7HGrTd/2T2fEh80evaPSFFNg4YrAtg58LxcOmZ/YVJxzXDwnzPwHpEaYHnbxbpSQUVK1ccOOxvcejvN+YnPhoZltHUrlOtdNJsVvvNkzV/C22QnI+N3uOefjF8+J3XGKI29+7LGfa8jJDdvc7eiHbWpS/F0zb7fNlI5r4sSOHmtzbMfKlQ+SRzW7CNVrXRVQRb/4CZpf3CjAjbtIGXTH/1ucrUHLn97+wdgvob0d8AhHx36JF+i1Nfi2JrbYYosttthiiy222GKLLbbYYostttj/l/3J3wx/8LfOfwDSRxpnHfrT5wAAAABJRU5ErkJggg=="
						width="180px" height="320px" border="2px solid black" style="margin-right: 50px;"
					>
					<%
					}
					%>
				</div>

				<div style="display: flex; flex-direction: column; width: 80%;">
					<h1 style="display: inline-block;"><%=list.get(i).getPd_name().replaceAll(" ", "&nbsp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\n", "<br>")%></h1>

					<%
					String pdExplane = list.get(i).getPd_explane();
					if (pdExplane.length() > 300)
					{
						pdExplane = pdExplane.substring(0, 300) + "...";
					}
					%>
					<%=pdExplane%><br>

					<p>
						저자 :
						<%=list.get(i).getPd_writer()%>
						| 출판사 :
						<%=list.get(i).getPd_com_name()%>
						| 가격 :
						<%= df.format(list.get(i).getPd_price()) %>원
					</p>

					<a href="view.jsp?pd_no=<%=list.get(i).getPd_no()%>" class="btn btn-primary" style="width: 150px;">구매 하기</a>
				</div>
			</div>

			<%
			}
			%>

		</div>
	</div>

	<div>
		<ul class="pagination" style="list-style: none; display: flex; justify-content: center;">
			<%
			List<Integer> pageList = pdcDAO.getPageList(pdcDAO.getListCount());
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
			<li style="margin-right: 10px; display: inline-block;"><a class="btn btn-primary" style="text-decoration: none; color: white;" href="welcome.jsp?pageNumber=<%=j%>"><%=j%></a></li>
			<%
			}
			else
			{
			%>
			<li style="margin-right: 10px; display: inline-block;"><a class="btn btn-outline-primary" style="text-decoration: none;" href="welcome.jsp?pageNumber=<%=j%>"><%=j%></a></li>
			<%
			}
			j++;
			}
			}
			%>
		</ul>
	</div>


	<%@ include file="footer.jsp"%>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/js/bootstrap.bundle.min.js" integrity="sha384-U1DAWAznBHeqEIlVSCgzq+c9gqGAJn5c/t99JyeKa9xxaYpSvHU5awsuZVVFIhvj" crossorigin="anonymous"></script>
</body>
</html>