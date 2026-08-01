<%@page import="user.UserDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="bucket.bucketDAO"%>
<%@ page import="pdc.pdcDAO"%>
<%@ page import="java.io.PrintWriter"%>
<%@ page import="java.io.File"%>
<%@ page import="java.util.Enumeration"%>
<%@ page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@ page import="com.oreilly.servlet.MultipartRequest"%>
<%@ page import="pdc.pdc"%>
<% request.setCharacterEncoding("UTF-8"); %>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>JSP 게시판 웹 사이트</title>
</head>
<body>
	<%
			String userID = null;
			if(session.getAttribute("userID") != null)
			{
				userID = session.getAttribute("userID") + "";
			}
			String no = null;
			String name = null;
			if(request.getParameter("no") != null)
			{
				no = request.getParameter("no") + "";
				
				name = new pdcDAO().getName(Integer.parseInt(no));
			}
			
			
			
			String realFolder="";
			String saveFolder = "bbsUpload";		//사진을 저장할 경로
			String encType = "utf-8";				//변환형식
			int maxSize=5*1024*1024;				//사진의 size
			
			ServletContext context = this.getServletContext();		//절대경로를 얻는다
			realFolder = context.getRealPath(saveFolder);			//saveFolder의 절대경로를 얻음
			
		
			
			bucketDAO a = new bucketDAO();
			
			
			
			String newFileName = name + "_" + no + "사진.jpg";
			File newFile = new File(realFolder + "\\" + newFileName);

			// Check if a file with the new name already exists
			if (newFile.exists()) {
			    // If the file exists, delete it
			    newFile.delete();
			}

			
			
			if(userID == null)
			{
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("alert('로그인을 하세요.')");
		script.println("location.href = 'login.jsp'");
		script.println("</script>");
			}
			else
			{
			bucketDAO bbsDAO = new bucketDAO();
			//int result = bbsDAO.write(bbs.getPost_title(), userID, bbs.getPost_content());
			int result = bbsDAO.delete(Integer.parseInt(no));
			if (result == -1) 
			{
				PrintWriter script = response.getWriter();
				script.println("<script>");
				script.println("alert('글쓰기에 실패했습니다.')");
				script.println("history.back()");
				script.println("</script>");
			} 
			else
			{
				PrintWriter script = response.getWriter();
				script.println("<script>");
				script.println("location.href = 'bucket.jsp'");
				script.println("</script>");
			}	
			}
	%>
</body>
</html>