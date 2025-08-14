<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Dashboard</title>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600&family=Poppins&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #127d58, #a8e6cf);
        margin: 0;
        padding: 0;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .dashboard {
        width: 90%;
        max-width: 1000px;
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 25px;
    }

    .card {
        background: rgba(255, 255, 255, 0.95);
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        text-align: center;
    }

    .card:hover {
        transform: translateY(-5px);
        box-shadow: 0 12px 25px rgba(0, 0, 0, 0.12);
    }

    h2 {
        font-family: 'Montserrat', sans-serif;
        color: #0b2545;
        margin-bottom: 20px;
    }

    a {
        display: block;
        text-decoration: none;
        color: #0ab68b;
        font-weight: 500;
        padding: 10px;
        margin: 8px 0;
        border-radius: 8px;
        background: #f9fdfd;
        border: 1px solid #b8e6dc;
        transition: background 0.3s ease, color 0.3s ease;
    }

    a:hover {
        background: #0ab68b;
        color: white;
    }
</style>
</head>
<body>

<div class="dashboard">
    <div class="card">
        <h2>Skill Giver</h2>
        <a href="offerskill.jsp">Offer Skill Sessions</a>
        <a href="viewoffer.jsp">View Offer Skill Sessions</a>
        <a href="deleteoffer.jsp">Delete Offer Skill Sessions</a>
        <a href="viewrequesters.jsp">View Requesters</a>
    </div>

    <div class="card">
        <h2>Skill Learner</h2>
        <a href="browseskills.jsp">Browse Skills</a>
        <a href="reqsessions.jsp">Request Sessions</a>
        <a href="viewstatus.jsp">View Status</a>
    </div>
</div>

</body>
</html>
