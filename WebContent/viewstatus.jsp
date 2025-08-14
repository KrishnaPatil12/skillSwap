<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="skillSwap.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>View My Requests</title>

<!-- Google Fonts - Poppins & Montserrat -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&family=Montserrat&display=swap" rel="stylesheet">

<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #f5fefd, #d8f5ef);
    margin: 0;
    padding: 20px;
}

h2 {
    font-family: 'Montserrat', sans-serif;
    text-align: center;
    color: #0b2545;
    margin-bottom: 30px;
}

/* Search Bar */
.search-bar {
    text-align: center;
    margin-bottom: 30px;
}

.search-bar input[type="text"] {
    padding: 8px 12px;
    border-radius: 5px;
    border: 1px solid #b8e6dc;
    font-size: 14px;
    outline: none;
    transition: 0.3s ease;
}

.search-bar input[type="text"]:focus {
    border-color: #0ab68b;
    box-shadow: 0 0 5px rgba(10, 182, 139, 0.4);
}

.search-bar button {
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

.search-bar button:hover {
    background-color: #089c76;
}

/* Table styling */
.table-container {
    width: 95%;
    margin: auto;
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    box-shadow: 0 8px 20px rgba(0,0,0,0.08);
    border-radius: 12px;
    overflow: hidden;
}

th, td {
    padding: 12px 15px;
    text-align: left;
    font-size: 14px;
}

th {
    background: linear-gradient(135deg, #0ab68b, #07936a);
    color: white;
    font-weight: 500;
}

tr {
    border-bottom: 1px solid #b8e6dc;
    transition: background-color 0.3s ease;
}

tr:hover {
    background-color: #b6e0ce;
}

td {
    color: #333;
}

.status-approved {
    color: green;
    font-weight: 600;
}

.status-rejected {
    color: red;
    font-weight: 600;
}

.status-pending {
    color: orange;
    font-weight: 600;
}

/* Empty state card */
.no-requests {
    text-align: center;
    padding: 40px;
    margin-top: 20px;
    background: white;
    box-shadow: 0 6px 15px rgba(0,0,0,0.08);
    border-radius: 12px;
    color: gray;
    font-weight: 500;
}
</style>
</head>
<body>

<h2>My Requests</h2>

<!-- Search Form -->
<div class="search-bar">
    <form action="viewstatus.jsp" method="get">
        <input type="text" name="skillname" placeholder="Search skill...">
        <button type="submit">Search</button>
    </form>
</div>

<div class="table-container">
<table>
    <tr>
        <th>Request ID</th>
        <th>Skill Requested</th>
        <th>Status</th>
    </tr>

<%
    int userId = Getset.getId();
    Connection con = null;
    PreparedStatement ps = null;
    PreparedStatement psSkill = null;
    ResultSet rs = null;
    ResultSet rsSkill = null;

    try {
        con = Dbconnection.connect();
        String sql = "SELECT id, offerId, status FROM skill_requests WHERE userId = ?";
        if(request.getParameter("skillname") != null && !request.getParameter("skillname").trim().isEmpty()){
            sql += " AND offerId IN (SELECT id FROM skill_offers WHERE skillName LIKE ?)";
        }
        ps = con.prepareStatement(sql);
        ps.setInt(1, userId);
        if(request.getParameter("skillname") != null && !request.getParameter("skillname").trim().isEmpty()){
            ps.setString(2, "%" + request.getParameter("skillname") + "%");
        }
        rs = ps.executeQuery();

        boolean hasRequests = false;

        while(rs.next()) {
            hasRequests = true;
            int requestId = rs.getInt("id");
            int offerId = rs.getInt("offerId");
            String status = rs.getString("status");
            String skillName = "Unknown";

            psSkill = con.prepareStatement("SELECT skillName FROM skill_offers WHERE id = ?");
            psSkill.setInt(1, offerId);
            rsSkill = psSkill.executeQuery();
            if (rsSkill.next()) {
                skillName = rsSkill.getString("skillName");
            }
            if (rsSkill != null) try { rsSkill.close(); } catch (Exception ignore) {}
            if (psSkill != null) try { psSkill.close(); } catch (Exception ignore) {}
%>
    <tr>
        <td><%= requestId %></td>
        <td><%= skillName %></td>
        <td class="status-<%= status.toLowerCase() %>"><%= status %></td>
    </tr>
<%
        }

        if (!hasRequests) {
%>
</table>
<div class="no-requests">No requests found.</div>
<%
        }
    } catch(Exception e) {
        e.printStackTrace();
%>
<tr><td colspan="3" style="color:red;">Error: <%= e.getMessage() %></td></tr>
<%
    } finally {
        if(rs != null) try { rs.close(); } catch(Exception ignore){}
        if(ps != null) try { ps.close(); } catch(Exception ignore){}
        if(con != null) try { con.close(); } catch(Exception ignore){}
    }
%>
</div>

</body>
</html>
