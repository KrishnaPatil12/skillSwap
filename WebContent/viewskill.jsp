<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="skillSwap.*" %>

<%
Connection con = null;
PreparedStatement pstmt = null;
ResultSet rs = null;

try {
    con = Dbconnection.connect();
    pstmt = con.prepareStatement("SELECT * FROM skill_offers");
    rs = pstmt.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Skill Sessions</title>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins:wght@400;500;600&display=swap" rel="stylesheet" />

<style>
  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #f5fefd, #d8f5ef);
    margin: 0;
    padding: 20px;
  }

  h2 {
    font-family: 'Montserrat', sans-serif;
    color: #0b2545;
    text-align: center;
    margin-bottom: 30px;
  }

  table {
    width: 100%;
    border-collapse: collapse;
    background: #ffffff;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    border-radius: 12px;
    overflow: hidden;
  }

  th, td {
    padding: 12px 15px;
    text-align: center;
    font-size: 14px;
  }

  th {
    background: #0ab68b;
    color: white;
    font-weight: 500;
  }

  tr {
    border-bottom: 1px solid #b8e6dc;
  }

  tr:hover {
    background-color: #b6e0ce;
  }

  img {
    max-width: 150px;
    border-radius: 8px;
  }
</style>
</head>
<body>

<h2>Skill Sessions</h2>

<table>
  <tr>
    <th>ID</th>
    <th>User ID</th>
    <th>Skill Name</th>
    <th>Skill Level</th>
    <th>Session Type</th>
    <th>Description</th>
    <th>Session Date</th>
    <th>Image</th>
  </tr>

<%
while(rs.next()) {
    int id = rs.getInt("id");
%>
  <tr>
    <td><%= id %></td>
    <td><%= rs.getInt(2) %></td>
    <td><%= rs.getString(3) %></td>
    <td><%= rs.getString(4) %></td>
    <td><%= rs.getString(5) %></td>
    <td><%= rs.getString("description") %></td>
    <td><%= rs.getDate(7) %></td>
    <td>
      <img src="DisplaySkillImage?id=<%= id %>" alt="Skill Image">
    </td>
  </tr>
<% } %>
</table>

</body>
</html>

<%
} catch (Exception e) {
    e.printStackTrace();
} finally {
    try { if (rs != null) rs.close(); } catch (Exception e) {}
    try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
    try { if (con != null) con.close(); } catch (Exception e) {}
}
%>
