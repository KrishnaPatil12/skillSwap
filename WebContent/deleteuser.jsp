<%@ page import="java.sql.*" %>
<%@ page import="skillSwap.*" %> 

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    con = Dbconnection.connect(); 
    String query = "SELECT * FROM user"; 
    ps = con.prepareStatement(query);
    rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Users</title>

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

<h2>Users List</h2>
<table>
  <tr>
    <th>Id</th>
    <th>Name</th>
    <th>Email</th>
    <th>Skills Known</th>
    <th>Is Verified</th>
    <th>Delete</th>
  </tr>
<%
    while (rs.next()) {
%>
  <tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getString("skillsKnown") %></td>
    <td><%= rs.getString("isVerified") %></td>
    <td>
        <a href="deluser.jsp?id=<%=rs.getInt("id")%>">
            <button class="delete-btn">Delete</button>
        </a>
    </td>
  </tr>
<%
    }
%>
</table>

</body>
</html>

<%
} catch (Exception e) {
    e.printStackTrace();
} finally {
    try { if (rs != null) rs.close(); } catch (Exception e) {}
    try { if (ps != null) ps.close(); } catch (Exception e) {}
    try { if (con != null) con.close(); } catch (Exception e) {}
}
%>
