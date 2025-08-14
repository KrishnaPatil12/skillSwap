<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="skillSwap.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Skill Offers</title>

<!-- Google Fonts -->
<link
  href="https://fonts.googleapis.com/css2?family=Montserrat&family=Poppins:wght@400;500;600&display=swap"
  rel="stylesheet"
/>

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
    text-align: left;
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
    border-radius: 6px;
    box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
  }

  .delete-btn {
    background-color: #e74c3c;
    border: none;
    color: white;
    padding: 6px 12px;
    border-radius: 5px;
    cursor: pointer;
    font-size: 14px;
    transition: background-color 0.3s ease;
  }

  .delete-btn:hover {
    background-color: #c0392b;
  }
</style>
</head>
<body>

<h2>Skill Offers</h2>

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
    <th>Delete</th>
  </tr>

<%
Connection con = Dbconnection.connect();
int ids=Getset.getId();
PreparedStatement pstmt = con.prepareStatement("SELECT * FROM skill_offers where userId=?");
pstmt.setInt(1,ids);
ResultSet rs = pstmt.executeQuery();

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
      <img src="DisplaySkillImage?id=<%= id %>" alt="Skill Image" style="max-width:150px;">
    </td>
    <td>
      <a href="delskill.jsp?id=<%=rs.getInt(1)%>">
        <button class="delete-btn">Delete</button>
      </a>
    </td>
  </tr>
<% } %>
</table>

</body>
</html>
