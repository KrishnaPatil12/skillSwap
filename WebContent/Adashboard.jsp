<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard - SkillSwap</title>

<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600&family=Poppins&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: #eafaf4;
        margin: 0;
        padding: 0;
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    header {
        width: 100%;
        background: linear-gradient(90deg, #0d5e4d, #2ea97d);
        padding: 20px;
        text-align: center;
        color: white;
        font-family: 'Montserrat', sans-serif;
        font-size: 26px;
        letter-spacing: 1px;
    }

    .dashboard {
        width: 90%;
        max-width: 800px;
        margin-top: 40px;
        display: flex;
        flex-direction: column;
        gap: 20px;
    }

    .dash-item {
        background:linear-gradient(134deg, #1a7f67, #a0e4c6);
        color: white;
        border-radius: 12px;
        padding: 20px;
        display: flex;
        align-items: center;
        gap: 20px;
        text-decoration: none;
        font-size: 18px;
        font-weight: 500;
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .dash-item:hover {
        transform: translateX(8px);
        box-shadow: 0 12px 24px rgba(0,0,0,0.15);
    }

    .dash-item i {
        font-size: 28px;
        background: rgba(255, 255, 255, 0.25);
        padding: 15px;
        border-radius: 50%;
    }

    .dash-text {
        flex: 1;
    }

    .dash-title {
        font-size: 20px;
        font-weight: bold;
        margin-bottom: 5px;
    }

    .dash-desc {
        font-size: 14px;
        opacity: 0.9;
    }
</style>
</head>
<body>

<header>
    Admin Dashboard
</header>

<div class="dashboard">
    <a href="viewuser.jsp" class="dash-item">
        <i class="fas fa-users"></i>
        <div class="dash-text">
            <div class="dash-title">View All Users</div>
            <div class="dash-desc">Check details of all registered users</div>
        </div>
    </a>

    <a href="deleteuser.jsp" class="dash-item">
        <i class="fas fa-user-times"></i>
        <div class="dash-text">
            <div class="dash-title">Delete Users</div>
            <div class="dash-desc">Remove unwanted or inactive accounts</div>
        </div>
    </a>

    <a href="viewskill.jsp" class="dash-item">
        <i class="fas fa-lightbulb"></i>
        <div class="dash-text">
            <div class="dash-title">View Skill Sessions</div>
            <div class="dash-desc">Browse all skill-sharing sessions</div>
        </div>
    </a>

    <a href="viewreq.jsp" class="dash-item">
        <i class="fas fa-tasks"></i>
        <div class="dash-text">
            <div class="dash-title">View Request Sessions</div>
            <div class="dash-desc">See pending and completed requests</div>
        </div>
    </a>
</div>

</body>
</html>
