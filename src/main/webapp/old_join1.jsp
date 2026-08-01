<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html"; charset="UTF-8">
<meta name="viewport" content="width=device-width", initial-scale"="1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.0/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-KyZXEAg3QhqLMpG8r+8fhAXLRk2vvoC2f3B09zVXn8CA5QIVfZOJ3BCsw2P0p/We" crossorigin="anonymous">




</head>
<body>
	<jsp:include page="menu.jsp"></jsp:include>

	<div class="container">
		<div class="col-lg-4">
			<div class="jumbotron" style="padding-top: 20px;">
				<form method="post" action="joinAction.jsp"  style="">
					<h3 style="text-align: center;">회원가입</h3>
					<div class="form-group" style="display: flex;">
					
						<input autocomplete=off type="text" class="form-control" placeholder="아이디" name="user_id" maxlength="20" id="userInput">
						
						<input type="button" class="btn btn-primary form-control" value="중복 체크" onclick="btn()" style="margin-left: 10px; width: 150px;">
						
						
						<!-- id를 check.jsp로 넘겨 중복을 체크하는 함수 -->
						<script type="text/javascript">
							function btn()
							{
								let id = document.getElementById("userInput").value;
								location.href = "check.jsp?input_text=" + id;
							}
						</script>
					</div><br>
					<div class="form-group">
						<input autocomplete=off type="password" class="form-control" placeholder="비밀번호" name="user_pwd" maxlength="20"><br>
					</div>
					<div class="form-group">
						<input autocomplete=off type="text" class="form-control" placeholder="이름" name="user_name" maxlength="20">
					</div>
					<br>
					
					<input type="submit" class="btn btn-primary form-control" value="회원가입">
				</form>
			</div>
		</div>
		<div class="col-lg-4"></div>
	</div>
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
</body>
</html>
