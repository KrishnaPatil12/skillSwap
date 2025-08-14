<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="skillSwap.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>User Login - SkillSwap</title>

<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@600&family=Poppins&display=swap" rel="stylesheet">

<style>
  body {
    font-family: 'Poppins', sans-serif;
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
  }

  h2 {
    font-family: 'Montserrat', sans-serif;
    color: #0b2545;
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
    transition: border-color 0.3s ease;
  }

  input:focus {
    border-color: #0ab68b;
    outline: none;
  }

  button {
    width: 100%;
    padding: 10px 16px;
    background: #0ab68b;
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
  .register-link {
  margin-top: 20px;
  font-size: 15px;
  color: #0b2545;
  font-weight: 500;
}

.register-link a {
  color: #0ab68b;
  font-weight: 600;
  text-decoration: none;
  transition: color 0.3s, transform 0.3s;
}

.register-link a:hover {
  color: #089e78;
  transform: scale(1.05);
}
  
</style>
</head>
<body>

<div class="login-card">
  <h2>User Login</h2>
  <form action="Ulogin.jsp" method="post">
    <label>Enter your Email:</label>
    <input type="text" name="email" placeholder="Email here" required>

    <label>Enter your Password:</label>
    <input type="password" name="pass" placeholder="Password here" required>

    <button type="submit">Login</button>
    
     <p class="register-link">
      New here? <a href="Uregister.jsp">Click to register</a>
    </p>
   
  </form>

<%
Connection con = Dbconnection.connect();
String email = request.getParameter("email");
String pass = request.getParameter("pass");
if (email != null && pass != null) {
    try {
        PreparedStatement pstmt = con.prepareStatement("select id from user where email=? and password=?");
        pstmt.setString(1, email);
        pstmt.setString(2, pass);
        ResultSet rs = pstmt.executeQuery();
        if (rs.next()) {
            int id = rs.getInt(1);
            Getset.setId(id);
            System.out.println(id);
            response.sendRedirect("Udashboard.jsp");
            return;
        } else {
            out.println("<p class='error'>Invalid email or password</p>");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
}
%>
</div>

</body>
</html>
