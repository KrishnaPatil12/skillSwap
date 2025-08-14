<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
	<%@ page import="skillSwap.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
Connection con=Dbconnection.connect();
String id=request.getParameter("id");
if(id!=null){
	int i=Integer.parseInt(id);
	try{
		PreparedStatement pstmt=con.prepareStatement("delete from skill_offers where id=?");
		pstmt.setInt(1,i);
		int exe=pstmt.executeUpdate();
		if(exe>0){
			response.sendRedirect("deleteoffer.jsp");
		}
	}
	catch(Exception e){
		e.printStackTrace();
	}
}

%>
</body>
</html>