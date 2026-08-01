<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<input type="button" onclick="goback()" value="뒤로가기"  class="btn btn-dark" style="float: right; margin: 10px;">
	
	<script type="text/javascript">
		function goback()
		{
			history.back();
		}
	</script>
</body>
</html>