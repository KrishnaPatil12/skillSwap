<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="skillSwap.*" %>

<%
    int userId = Getset.getId();
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = Dbconnection.connect();

        // Handle skill request submission
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String offerIdStr = request.getParameter("offerId");
            if (offerIdStr != null) {
                int offerId = Integer.parseInt(offerIdStr);
                PreparedStatement insertPs = con.prepareStatement(
                    "INSERT INTO skill_requests (userId, offerId, status) VALUES (?, ?, ?)"
                );
                insertPs.setInt(1, userId);
                insertPs.setInt(2, offerId);
                insertPs.setString(3, "Pending");
                insertPs.executeUpdate();
                out.println("<p style='color:green; text-align:center;'>Request sent successfully!</p>");
                if (insertPs != null) try { insertPs.close(); } catch (Exception ignore) {}
            }
        }

        // Handle search functionality
        String skillname = request.getParameter("skillname");
        if (skillname != null && !skillname.trim().isEmpty()) {
            ps = con.prepareStatement("SELECT * FROM skill_offers WHERE skillName LIKE ?");
            ps.setString(1, "%" + skillname + "%");
        } else {
            ps = con.prepareStatement("SELECT * FROM skill_offers");
        }
        rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Available Skills</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<style>
body { font-family: 'Poppins', sans-serif; background-color: #ebf9fb; margin:0; padding:20px; }
h2 { text-align:center; color:#333; margin-bottom:20px; }

.search-box { width:300px; margin:0 auto 20px; display:flex; }
.search-box input { flex:1; padding:8px; border:2px solid #ccc; border-radius:4px 0 0 4px; outline:none; }
.search-box button { padding:8px 12px; border:none; background-color:#4CAF50; color:white; border-radius:0 4px 4px 0; cursor:pointer; }
.search-box button:hover { background-color:#45a049; }

.skills-container { display:flex; flex-wrap:wrap; gap:20px; justify-content:center; }
.skill-card { border:1px solid #ccc; border-radius:8px; width:250px; background:#fff; box-shadow:0 4px 8px rgba(0,0,0,0.1); transition: transform 0.2s ease-in-out, background-color 0.2s; overflow:hidden; }
.skill-card:hover { background-color:#b6e0ce; transform:translateY(-5px); }
.skill-card img { width:100%; height:150px; object-fit:cover; }

.skill-details { padding:10px; }
.skill-details h3 { margin:0 0 10px; font-size:18px; color:#222; }
.skill-details p { margin:5px 0; font-size:14px; color:#555; }

.request-btn { background-color:#4CAF50; color:white; padding:8px 12px; border:none; border-radius:4px; cursor:pointer; width:100%; font-size:14px; margin-top:10px; transition: background-color 0.2s; }
.request-btn:hover { background-color:#45a049; }

</style>
</head>
<body>

<h2>Available Skills</h2>

<form method="get" class="search-box">
    <input type="text" name="skillname" placeholder="Search skill offer..." 
        value="<%= request.getParameter("skillname") != null ? request.getParameter("skillname") : "" %>">
    <button type="submit">Search</button>
</form>

<div class="skills-container">
<%
    boolean hasSkills = false;
    while (rs.next()) {
        hasSkills = true;
        int offerId = rs.getInt("id");
        String skillName = rs.getString("skillName");
        String level = rs.getString("level");
        String date = rs.getString("date");
        String sessionType = rs.getString("sessionType");
%>
    <div class="skill-card">
        <img src="DisplaySkillImage?id=<%= offerId %>" alt="<%= skillName %>">
        <div class="skill-details">
            <h3><%= skillName %></h3>
            <p><b>Level:</b> <%= level %></p>
            <p><b>Date:</b> <%= date %></p>
            <p><b>Mode:</b> <%= sessionType %></p>
            <form method="post">
                <input type="hidden" name="offerId" value="<%= offerId %>">
                <button type="submit" class="request-btn">Request</button>
            </form>
        </div>
    </div>
<%
    }
    if (!hasSkills) {
%>
    <p style="text-align:center; color:gray;">No skill offers found.</p>
<%
    }
%>
</div>

</body>
</html>

<%
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception ignore) {}
        if (ps != null) try { ps.close(); } catch (Exception ignore) {}
        if (con != null) try { con.close(); } catch (Exception ignore) {}
    }
%>
