<%@page import="user.UserDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="pdc.pdcDAO" %>
<%@ page import="java.io.PrintWriter" %>
<%@ page import="java.io.File" %>
<%@ page import="java.util.Enumeration" %>
<%@ page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@ page import="com.oreilly.servlet.MultipartRequest"%>
 <%@ page import="pdc.pdc" %>
<% request.setCharacterEncoding("UTF-8"); %>

<%-- <jsp:useBean id="pdc" class="pdc.pdc" scope="page" />
<jsp:setProperty name="pdc" property="pd_name" />
<jsp:setProperty name="pdc" property="pd_price" />
<jsp:setProperty name="pdc" property="pd_writer" />
<jsp:setProperty name="pdc" property="pd_com_name" />
<jsp:setProperty name="pdc" property="pd_writed_date" />
<jsp:setProperty name="pdc" property="pd_page" />
<jsp:setProperty name="pdc" property="pd_explane" /> --%>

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
		
		
		String realFolder="";
		String saveFolder = "bbsUpload";		//사진을 저장할 경로
		String encType = "utf-8";				//변환형식
		int maxSize=5*1024*1024;				//사진의 size
				
		ServletContext context = this.getServletContext();		//절대경로를 얻는다
		realFolder = context.getRealPath(saveFolder);			//saveFolder의 절대경로를 얻음
				
		MultipartRequest multi = null;

		//파일업로드를 직접적으로 담당		
		multi = new MultipartRequest(request,realFolder,maxSize,encType,new DefaultFileRenamePolicy());
		
		String page1 = multi.getParameter("pd_page");
		String writed_date = multi.getParameter("pd_writed_date");
		String name = multi.getParameter("pd_name");
		String price = multi.getParameter("pd_price");
		String writer = multi.getParameter("pd_writer");
		String com_name = multi.getParameter("pd_com_name");
		String explane = multi.getParameter("pd_explane");
		String id = multi.getParameter("id");
		
		pdcDAO a = new pdcDAO();
		
		
		
		String newFileName = name + "_" + id + "사진.jpg";
		File newFile = new File(realFolder + "\\" + newFileName);

		// Check if a file with the new name already exists
		if (newFile.exists()) {
		    // If the file exists, delete it
		    newFile.delete();
		}

		String fileName = multi.getFilesystemName("fileName");

		if (fileName != null) {
		    File oldFile = new File(realFolder + "\\" + fileName);

		    // Rename the old file to the new name
		    if (oldFile.renameTo(newFile)) {
		        // Renaming was successful, you can perform any additional operations here
		    } else {
		        // Handle any error that occurred during renaming
		        System.out.println("File renaming failed.");
		    }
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
			/* if(pdc.getPd_page() == 0 || pdc.getPd_writed_date() == null || pdc.getPd_explane() == null || pdc.getPd_name() == null || pdc.getPd_price() == 0 || pdc.getPd_writer() == null || pdc.getPd_com_name() == null) */
			
			if(page1 == "0" || writed_date == null || explane == null || name == null || price == null || writer == null || com_name == null)
			{
				PrintWriter script = response.getWriter();
				script.println("<script>");
				script.println("alert('" + page1 + "')");
				/* script.println("alert('입력이 되지 않은 사항이 있습니다.')"); */
				script.println("history.back()");
				script.println("</script>");
			}else
			{
				pdcDAO bbsDAO = new pdcDAO();
				//int result = bbsDAO.write(bbs.getPost_title(), userID, bbs.getPost_content());
				int result = bbsDAO.update(Integer.parseInt(id), userID, name, explane, Integer.parseInt(price) , writer, Integer.parseInt(page1), writer, com_name);
				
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
					script.println("location.href = 'welcome.jsp'");
					script.println("</script>");
				}	
		}
	
		
		}
	%>
</body>
</html>