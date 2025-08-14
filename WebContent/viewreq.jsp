<%@ page import="java.sql.*" %>
<%@ page import="skillSwap.Dbconnection" %>

<html>
<head>
    <title>View Requesters</title>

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
            width: 80%;
            margin: 0 auto;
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

        a {
            text-decoration: none;
            font-weight: 500;
        }

        .approve {
            color: #0ab68b;
        }

        .reject {
            color: #d9534f;
        }
    </style>
</head>
<body>
    <h2>Skill Requests</h2>

    <table>
        <tr>
            <th>Requester</th>
            <th>Skill</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>

<%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = Dbconnection.connect();

        ps = con.prepareStatement("SELECT * FROM skill_requests");
        rs = ps.executeQuery();

        while (rs.next()) {
            int requestId = rs.getInt("id");
            int userId = rs.getInt("userId");
            int offerId = rs.getInt("offerId");
            String status = rs.getString("status");

            // Fetch requester name
            String requesterName = "";
            PreparedStatement psUser = con.prepareStatement("SELECT name FROM user WHERE id = ?");
            psUser.setInt(1, userId);
            ResultSet rsUser = psUser.executeQuery();
            if (rsUser.next()) {
                requesterName = rsUser.getString("name");
            }
            rsUser.close();
            psUser.close();

            // Fetch skill name
            String skillName = "";
            PreparedStatement psSkill = con.prepareStatement("SELECT skillName FROM skill_offers WHERE id = ?");
            psSkill.setInt(1, offerId);
            ResultSet rsSkill = psSkill.executeQuery();
            if (rsSkill.next()) {
                skillName = rsSkill.getString("skillName");
            }
            rsSkill.close();
            psSkill.close();
%>
        <tr>
            <td><%= requesterName %></td>
            <td><%= skillName %></td>
            <td><%= status %></td>
            <td>
                <a class="approve" href="approve.jsp?id=<%= requestId %>">Approve</a> | 
                <a class="reject" href="reject.jsp?id=<%= requestId %>">Reject</a>
            </td>
        </tr>
<%
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (ps != null) try { ps.close(); } catch (Exception e) {}
        if (con != null) try { con.close(); } catch (Exception e) {}
    }
%>
    </table>
</body>
</html>
