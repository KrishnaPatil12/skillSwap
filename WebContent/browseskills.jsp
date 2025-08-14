<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="skillSwap.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Skill Offers - Search</title>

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

  form {
    text-align: center;
    margin-bottom: 30px;
  }

  label {
    font-weight: 500;
    margin-right: 10px;
    color: #0b2545;
  }

  input[type="text"] {
    padding: 8px 12px;
    border-radius: 5px;
    border: 1px solid #b8e6dc;
    font-size: 14px;
    outline: none;
    transition: 0.3s ease;
  }

  input[type="text"]:focus {
    border-color: #0ab68b;
    box-shadow: 0 0 5px rgba(10, 182, 139, 0.4);
  }

  button {
    padding: 8px 14px;
    background-color: #0ab68b;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 14px;
    margin-left: 10px;
    transition: background-color 0.3s ease;
  }

  button:hover {
    background-color: #089c76;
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
</style>
</head>
<body>

<h2>Search Skill Offers</h2>

<form action="browseskills.jsp" method="get">
    <label>Enter Skill Name:</label>
    <input type="text" name="skillname" placeholder="Skill name here">
    <button type="submit">Search</button>
</form>

<%
Connection con = Dbconnection.connect();
String skillname = request.getParameter("skillname");

PreparedStatement pstmt;
if (skillname != null && !skillname.trim().isEmpty()) {
    pstmt = con.prepareStatement("SELECT * FROM skill_offers WHERE skillname LIKE ?");
    pstmt.setString(1, "%" + skillname + "%");
} else {
    pstmt = con.prepareStatement("SELECT * FROM skill_offers");
}
ResultSet rs = pstmt.executeQuery();
%>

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
    <td><%= rs.getInt("userid") %></td>
    <td><%= rs.getString("skillname") %></td>
    <td><%= rs.getString("level") %></td>
    <td><%= rs.getString("sessiontype") %></td>
    <td><%= rs.getString("description") %></td>
    <td><%= rs.getDate("date") %></td>
    <td>
      <img src="DisplaySkillImage?id=<%= id %>" alt="Skill Image" style="max-width:150px;">
    </td>
  </tr>
<% } %>
</table>

</body>
</html>
