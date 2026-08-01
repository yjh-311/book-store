<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="pdc.pdcDAO"%>
<%@ page import="pdc.pdc"%>
<%@ page import="java.io.PrintWriter"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
	
	int pageNumber = 1;
	if (request.getParameter("id") != null)
	{
		pageNumber = Integer.parseInt(request.getParameter("id"));
	}
	pdcDAO pdc1 = new pdcDAO();
	int res = pdc1.delete(pageNumber);
	
	PrintWriter script = response.getWriter();
	script.println("<script>");
	script.println("alert('" + pdc1.getName(pageNumber) + "가 삭제됨')");
	script.println("location.href = 'admin_book.jsp'");
	script.println("</script>");
	%>
</body>
</html>