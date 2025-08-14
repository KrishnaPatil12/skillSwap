<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="skillSwap.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Admin Login - SkillSwap</title>

<!-- Google Fonts -->
<link
  href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600&family=Poppins:wght@400;500&display=swap"
  rel="stylesheet"
/>

<style>
  body {
    font-family: 'Poppins', sans-serif;
    background-color: #f8fafc;
    background: linear-gradient(135deg, #f5fefd, #d8f5ef);
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
  }

  .login-card {
    background: #ffffff;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    width: 100%;
    max-width: 400px;
    text-align: center;
    animation: fadeIn 0.4s ease;
  }

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  h2 {
    font-family: 'Montserrat', sans-serif;
    color: #0b2545; /* Navy accent */
    margin-bottom: 30px;
  }

  label {
    display: block;
    margin-bottom: 8px;
    color: #0b2545;
    font-weight: 500;
    text-align: left;
  }

  input[type="text"],
  input[type="password"] {
    width: 100%;
    padding: 10px 14px;
    margin-bottom: 20px;
    border: 1px solid #b8e6dc;
    border-radius: 8px;
    background: #f9fdfd;
    font-size: 14px;
    transition: border-color 0.3s ease, box-shadow 0.3s ease;
  }

  input:focus {
    border-color: #0ab68b; /* Teal primary */
    outline: none;
    box-shadow: 0 0 0 3px rgba(10, 182, 139, 0.15);
  }

  button {
    width: 100%;
    padding: 10px 16px;
    background: #0ab68b; /* Teal primary */
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 500;
    cursor: pointer;
    transition: background 0.3s ease;
  }

  button:hover {
    background: #089e78;
  }

  p.error {
    color: red;
    margin-top: 15px;
    font-size: 14px;
  }
</style>
</head>
<body>

<div class="login-card">
  <h2>Admin Login</h2>
  <form action="Alogin.jsp" method="post">
    <label>Enter your Email:</label>
    <input type="text" name="email" placeholder="Email here" required>

    <label>Enter your Password:</label>
    <input type="password" name="pass" placeholder="Password here" required>

    <button type="submit">Login</button>
  </form>

<%
String email = request.getParameter("email");
String password = request.getParameter("pass");
if(email != null && password != null){
    if("admin@gmail".equals(email) && "admin123".equals(password)) {
        response.sendRedirect("Adashboard.jsp");
    } else {
        out.println("<p class='error'>Unable to login. Invalid credentials.</p>");
    }
}
%>
</div>

</body>
</html>
