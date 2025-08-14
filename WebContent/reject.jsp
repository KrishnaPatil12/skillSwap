<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="skillSwap.*" %>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String id=request.getParameter("id");
if(id != null ){
	int ids = Integer.parseInt(id);
	Connection con=Dbconnection.connect();
	try{
		PreparedStatement pstmt=con.prepareStatement("update skill_requests set status=? where id=?");
		pstmt.setString(1,"Rejected");
		pstmt.setInt(2,ids);
		int rowsUpdated = pstmt.executeUpdate();
	    if (rowsUpdated == 0) {
	        out.println(" No matching record found.");
	    } else {
	        response.sendRedirect("viewrequesters.jsp");
	    }
		
	}catch(Exception e){
		e.printStackTrace();
	}	
}

%>
</body>
</html>