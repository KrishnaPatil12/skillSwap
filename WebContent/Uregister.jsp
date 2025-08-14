<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="skillSwap.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>User Register</title>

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
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
  }

  .register-card {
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
  input[type="email"],
  input[type="password"],
  textarea {
    width: 100%;
    padding: 10px 14px;
    margin-bottom: 20px;
    border: 1px solid #b8e6dc;
    border-radius: 8px;
    background: #f9fdfd;
    transition: border-color 0.3s ease;
    font-family: 'Poppins', sans-serif;
    font-size: 14px;
  }

  input:focus,
  textarea:focus {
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
</style>

</head>
<body>
<div class="register-card">
  <h2>User Registration</h2>
  <form action="Uregister.jsp" method="post">
    <label>Enter your Name :</label>
    <input type="text" name="Name" placeholder="Name here" required>

    <label>Enter your Email :</label>
    <input type="text" name="email" placeholder="Email here" required>

    <label>Enter your Password :</label>
    <input type="password" name="pass" placeholder="Password here" required>
    
    <label>Enter Skills Known :</label>
    <textarea name="skills" rows="5" cols="30" placeholder="Enter your Skills here..." required></textarea>
    
    <button type="submit">Submit</button>
  </form>

<%
Connection con=Dbconnection.connect();
String name=request.getParameter("Name");
String skills=request.getParameter("skills");
String email=request.getParameter("email");
String pass=request.getParameter("pass");
if(email!=null && name!=null && pass!=null && skills!=null) {
    int id=0;
    try {
        PreparedStatement pstmt=con.prepareStatement("insert into user values (?,?,?,?,?,?)");
        pstmt.setInt(1,id);
        pstmt.setString(2,name);
        pstmt.setString(3,email);
        pstmt.setString(4,pass);
        pstmt.setString(5,skills);
        pstmt.setString(6,"Not Yet");
        int i=pstmt.executeUpdate();
        Getset.setId(id);
        if(i>0){
            response.sendRedirect("Udashboard.jsp");
        } else {
            out.println("<p style='color:red; margin-top:15px;'>Invalid! Try again</p>");
        }
    } catch(Exception e) {
        e.printStackTrace();
    }
}
%>
</div>
</body>
</html>
