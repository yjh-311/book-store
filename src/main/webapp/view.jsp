<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="pdc.pdc"%>
<%@ page import="pdc.pdcDAO"%>
<%@ page import="user.UserDAO"%>
<%@ page import="comment.Comment"%>
<%@ page import="comment.CommentDAO"%>
<%@ include file="include.jsp"%>
<%@ page import="java.text.DecimalFormat"%>
<%
DecimalFormat df = new DecimalFormat("#,###");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta http-equiv="Content-Type" content="text/html" ; charset="UTF-8">
<meta name="viewport" content="width=device-width" , initial-scale"="1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-KyZXEAg3QhqLMpG8r+8fhAXLRk2vvoC2f3B09zVXn8CA5QIVfZOJ3BCsw2P0p/We" crossorigin="anonymous">

<style>
#product>.view>article {
	width: 100%;
	height: auto;
	overflow: hidden;
}

#product>.view>.info>div {
	float: left;
	width: 50%;
	height: 100%;
	padding: 10px;
	box-sizing: border-box;
}

#product>.view>.info>.image>img {
	width: 200px;
	height: 300px;
	margin-left: auto;
	margin-right: auto;
}

#product>.view>.info>.summary>nav {
	border-bottom: 1px solid #eaeaea;
	padding-bottom: 10px;
	margin-bottom: 12px;
	overflow: hidden;
}

#product>.view>.info>.summary>nav>h1 {
	float: left;
	color: #0231a6;
	font-weight: bold;
	font-size: 1.5em;
}

#product>.view>.info>.summary>nav>h2 {
	float: right;
	color: #777;
	margin-top: 8px;
}

#product>.view>.info>.summary>nav>h3 {
	font-size: 18px;
	font-weight: bold;
	color: #1e2732;
}

#product>.view>.info>.summary>nav>p {
	font-size: 14px;
	color: #474747;
	line-height: 36px;
	letter-spacing: -1px;
}

#product>.view>.info>.summary>nav:nth-child(2)>.rating>a {
	color: #346aff;
	text-decoration: underline;
}

#product>.view>.info>.summary .org_price>del {
	font-size: 18px;
	color: #aaa;
}

#product>.view>.info>.summary .org_price>del::after {
	content: "원";
}

#product>.view>.info>.summary .org_price>span {
	color: #eb000a;
	font-size: 16px;
	margin-left: 6px;
}

#product>.view>.info>.summary .org_price>span::after {
	content: "↓";
}

#product>.view>.info>.summary .dis_price>ins {
	font-size: 26px;
	font-weight: bold;
	text-decoration: none;
}

#product>.view>.info>.summary .dis_price>ins::after {
	content: "원";
}

#product>.view>.info>.summary .delivery {
	font-size: 16px;
	color: #2e8de5;
}

#product>.view>.info>.summary .origin {
	font-size: 16px;
}

#product>.view>.info>.summary .arrival {
	font-size: 14px;
	margin-left: 10px;
}

#product>.view>.info>.summary .desc {
	display: block;
	color: #aaa;
}

#product>.view>.info>.summary .card>i {
	display: inline-block;
	width: 30px;
	height: 18px;
	top: 4px;
	font-size: 0;
	vertical-align: text-top;
	margin-right: 2px;
}

#product>.view>.info>.summary .cardfree>i {
	background-position: -126px 0;
}

#product>.view>.info>.summary .cardadd>i {
	background-position: -51px -21px;
}

#product>.view>.info>.summary .banner {
	width: 100%;
}

#product>.view>.info>.summary .count {
	position: relative;
	width: 100px;
	height: 40px;
}

#product>.view>.info>.summary .count>button {
	position: absolute;
	width: 21px;
	height: 21px;
	background-image: url(./img/ico_sprites.png);
	font-size: 0;
	background-color: transparent;
	border: none;
}

#product>.view>.info>.summary .count>input[name=num] {
	position: absolute;
	left: 30px;
	top: 0;
	width: 30px;
	height: 21px;
	border: 1px solid #ececec;
	font-size: 14px;
	text-align: center;
}

#product>.view>.info>.summary .count>.decrease {
	left: 0;
	top: 0;
	background-position: 0px -74px;
}

#product>.view>.info>.summary .count>.increase {
	left: 70px;
	top: 0;
	background-position: -48px -74px;
}

#product>.view>.info>.summary .total {
	overflow: hidden;
	margin-top: 16px;
}

#product>.view>.info>.summary .total>span {
	float: right;
	display: inline-block;
	line-height: 38px;
	font-size: 24px;
	font-weight: bold;
	color: #000;
	text-align: right;
	letter-spacing: -0.5px;
}

#product>.view>.info>.summary .total>span::after {
	content: "원";
}

#product>.view>.info>.summary .total>em {
	float: right;
	display: block;
	width: 100px;
	height: 22px;
	padding: 10px 0 0;
	font-size: 16px;
	line-height: 22px;
	color: #5e636d;
	letter-spacing: -1px;
}

#product>.view>.info>.summary .button {
	overflow: hidden;
	margin-top: 16px;
}

#product>.view>.info>.summary .button>input {
	float: left;
	width: 49%;
	height: 50px;
	margin: 2px;
	font-size: 20px;
	font-weight: bold;
	border-radius: 2px;
	cursor: pointer;
}

#product>.view>.info>.summary .button>.cart {
	background: #fff;
	border: 1px solid #d9d9d9;
	color: #233594;
}

.order {
	background: #2e8de5;
	border: 1px solid #217fd7;
	color: #fff;
}

#product>.view>.review>.paging>.num>a.on {
	/* color: #fe434c;
	font-weight: bold; */
	
}

#product>.view>article>nav {
	border-bottom: 1px solid #a4a9b0;
	padding: 6px 0;
	margin-bottom: 12px;
	overflow: hidden;
}

#product>.view>article>nav>p {
	float: left;
	color: #777;
	margin-top: 6px;
	margin-left: 6px;
}

#product>.view>article>nav>h1 {
	float: left;
	color: #1e2732;
	font-weight: bold;
	font-size: 1.5em;
}

#product>.view>.notice>table {
	width: 100%;
}

#product>.view>.notice>table:nth-of-type(2) {
	border-top: 1px solid #ececec;
}

#product>.view>.notice>table tr>td {
	padding: 5px 0 6px 21px;
	font-size: 14px;
	color: #777;
}

#product>.view>.notice>table tr>td:nth-child(1) {
	width: 20%;
	color: #222;
}

#product>.view>.review>ul {
	padding: 10px;
	box-sizing: border-box;
}

#product>.view>.review>ul>li {
	padding-top: 16px;
	border-bottom: 1px solid #ececec;
	box-sizing: border-box;
}

#product>.view>.review>ul>li>div {
	overflow: hidden;
}

#product>.view>.review>ul>li>div>h5 {
	float: left;
}

#product h5.rating {
	width: 150px;
	height: 20px;
	font-size: 0px;
	background-image: url(./img/ico_rating_star.png);
	background-repeat: no-repeat;
	background-position: 36px 0px;
	text-indent: 86px;
}

#product>.view>.review>ul>li>h3 {
	color: #555;
	margin-top: 6px;
}

#product>.view>.review>ul>li>p {
	width: 100%;
	height: 60px;
	color: #555;
	font-size: 14px;
	line-height: 19px;
	word-break: break-all;
	word-wrap: break-word;
	margin-top: 10px;
}

#product>.view>.review>.paging {
	width: 100%;
	padding: 30px 0;
	text-align: center;
}

#product>.view>.notice>.notice {
	margin: 20px 0;
	padding: 21px 26px 20px 19px;
	line-height: 20px;
	font-size: 14px;
	color: #757c8a;
	background: #fafafa;
	border-radius: 2px;
	white-space: normal;
}

#product>.view>.review>.paging>span>a {
	/* color: #777;
	font-size: 11px;
	letter-spacing: -1px; */
	
}

#product>.view>.review>.paging>.num>a {
	/* display: inline-block;
	min-width: 14px;
	margin: 0 2px;
	padding: 8px 9px;
	border: 1px solid #c4c4c4;
	color: #000;
	font-size: 12px;
	text-align: center;
	text-decoration: none; */
	
}

#product>.view>.review>.paging>.num>a.on {
	/* color: #fe434c;
	font-weight: bold; */
	
}
</style>
</head>
<body>
	<%@ include file="menu.jsp"%>
	<%
	/* String userID = null;
	if (session.getAttribute("userID") != null) {
		userID = (String) session.getAttribute("userID");
	}

	String user_name = null;
	if (session.getAttribute("user_name") != null) {
		user_name = (String) session.getAttribute("user_name");
	} */

	int pdcID = 0;
	if (request.getParameter("pd_no") != null) {
		pdcID = Integer.parseInt(request.getParameter("pd_no"));
	}

	/* int pageNumber = 0;
	if (request.getParameter("pageNumber") != null) {
		pageNumber = Integer.parseInt(request.getParameter("pageNumber"));
	} */
	pdc pdc1 = new pdcDAO().getPdc(pdcID);
	pdcDAO pdcDAO = new pdcDAO();
	%>

	<div id="wrapper">
		<main id="product">
			<aside></aside>
			<section class="view">
				<nav>
					<h1>상품보기</h1>
				</nav>
				<article class="info">
					<div class="image">
						<%
						//String real = "C:\\Users\\유지환\\eclipse-workspace\\.metadata\\.plugins\\org.eclipse.wst.server.core\\tmp1\\wtpwebapps\\ts2\\bbsUpload";
						String real = application.getRealPath("/bbsUpload");
						File viewFile = new File(real + "\\" + pdc1.getPd_name() + "_" + pdc1.getPd_no() + "사진.jpg");

						if (viewFile.exists()) {
						%><div style="text-align: center;">

							<img src="bbsUpload/<%=pdc1.getPd_name()%>_<%=pdc1.getPd_no()%>사진.jpg" border="2px solid black" style="margin-right: 50px; width: 360px; height: 640px;">
						</div>
						<%
						} else {
						%><div style="text-align: center;">
							<img
								src="data:image/png;base64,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"
								style="margin-right: 50px; width: 360px; height: 640px;" border="2px solid black"
							>
						</div>
						<%
						}
						%>
					</div>
					<div class="summary">
						<nav>
							<h1><%=pdc1.getPd_name()%></h1>
							<h3 style="float: right;">
								상품번호 :
								<span><%=pdcID%></span>
							</h3>

						</nav>
						<nav>
							<h3><%=pdc1.getPd_com_name()%></h3>
							<p><%=pdc1.getPd_explane()%></p>
						</nav>
						<nav>
							<div class="dis_price">
								<h3>상품 가격</h3>
								<ins><%=df.format(pdc1.getPd_price())%></ins>
							</div>
						</nav>




						<div>
							<h3>수량</h3>
							<input type="button" value="-" onclick="decrement()" class="order">
							<input type="text" id="num" value="1" readonly style="width: 50px; text-align: center;">
							<input type="button" value="+" onclick="increment()" class="order">
						</div>

						<script>
							function increment() {
								var num = document.getElementById('num');
								num.value = parseInt(num.value, 10) + 1;
								updateTotal();
							}

							function decrement() {
								var num = document.getElementById('num');
								num.value = parseInt(num.value, 10) - 1;
								updateTotal();
							}

							function numberWithCommas(x) {
							    return x.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",");
							}

							function updateTotal() {
							    var num = document.getElementById('num');
							    var total = document.getElementById('num1');
							    
							    var myVariable = num.value * <%=pdc1.getPd_price()%>;

							    // input 요소의 value 속성에 JavaScript 변수 값 설정
							    document.getElementById('ct').value = myVariable;
							    
							    var myVariable1 = num.value;

							    // input 요소의 value 속성에 JavaScript 변수 값 설정
							    document.getElementById('pc').value = myVariable1;

							    var totalValue = num.value * <%=pdc1.getPd_price()%>;
							    total.innerHTML = numberWithCommas(totalValue);
							}
							
							function buc() {
								var num = document.getElementById('num');
								var total = num.value *
						<%=pdc1.getPd_price()%>
							;
								var addr = 'bucketAction.do?total=';
								addr += total;
								addr += "&pd_no=" +
						<%=pdc1.getPd_no()%>
							;
								addr += "&pd_count=" + num.value;

								location.href = addr;
							}
						</script>








						<div class="total">
							<span id="num1"><%=df.format(pdc1.getPd_price())%></span>
							<em>총 상품금액</em>
						</div>
						<div class="button">
							<form action="sum.do" class="button">
								<input id="ct" type="hidden" name="price" value="<%=df.format(pdc1.getPd_price())%>">
								<input type="hidden" value="<%=pdcID%>" name="no">
								<input type="hidden" value="0" name="bc_no">
								<input id="pc" type="hidden" name="pd_count" value="1">
								<input type="button" class="cart" value="장바구니" onclick="buc()">
								<input type="submit" class="order" value="구매하기">
							</form>
						</div>
					</div>
				</article>

				<article class="review">
					<nav>
						<h1>상품리뷰</h1>
					</nav>

					<%
					if (userID != null) {
					%>
					<div class="container">
						<div class="form-group">
							<form method="post" action="commentAction.do?bbsID=<%=pdcID%>">
								<table class="table table-striped" style="text-align: center; border: 1px solid #dddddd">
									<tr>
										<td style="border-bottom: none; width: 100px" valign="middle">
											<%=user_name%></td>
										<td>
											<input autocomplete=off type="text" style="height: 100px;" class="form-control" name="comment_text" maxlength="100">
										</td>
										<td style="width: 70px;">
											<br>
											<input type="submit" class="btn btn-primary" value="댓글 작성" style="height: 60px;">
										</td>
									</tr>
								</table>
							</form>
						</div>
					</div>
					<%
					}
					%>
					<ul>
						<%
						CommentDAO commentDAO = new CommentDAO();
						UserDAO userDAO = new UserDAO();
						ArrayList<Comment> list1 = commentDAO.getList(pdcID);
						for (int i = 0; i < list1.size(); i++) {
						%>
						<li><div class="alert alert-secondary" style="padding-left: 0px; padding-right: 0px;">
								<div class="alert alert-dark">
									<span><%=userDAO.getUserName(list1.get(i).getUser_id())%>
										<div style="float: right;">
											<%=list1.get(i).getComment_date().substring(0, 11) + list1.get(i).getComment_date().substring(11, 13) + "시"
		+ list1.get(i).getComment_date().substring(14, 16) + "분"%>
										</div>
									</span>
								</div>
								<h3>
									&nbsp;
									<%=list1.get(i).getComment_text()%></h3>
								<%
								if (list1.get(i).getUser_id().equals(userID)) {
								%>
								<div style="margin-left: 10px; height: auto; width: auto;">
									<a type="button" onclick="nwindow(<%=pdcID%>,<%=list1.get(i).getComment_id()%>)" class="btn btn-primary">수정</a>
									<a href="commentDeleteAction.do?bbsID=<%=pdcID%>&commentID=<%=list1.get(i).getComment_id()%>" class="btn btn-primary">삭제</a>
								</div>
								<%
								}
								%>
							</div></li>
						<%
						}
						%>
					</ul>
				</article>
			</section>
		</main>

	</div>

	<script type="text/javascript">
	function nwindow(bbsID,commentID)
	{
		window.name = "commentParant";				//이름이 없으니까 그냥 이름을 설정해줍니다.
		var url= "commentUpdate.do?bbsID="+bbsID+"&commentID="+commentID;
		window.open(url,"","width=600,height=230,left=300");		//자식창이 되는 주소를 오픈해줌 (크기도 설정해 줍니다.)
	}
</script>
</body>
</html>