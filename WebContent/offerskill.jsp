<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Offer Skills</title>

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

  .offer-card {
    background: #ffffff;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
    width: 100%;
    max-width: 500px;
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
  input[type="date"],
  select,
  textarea,
  input[type="file"] {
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
  select:focus,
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

  #preview {
    display: block;
    max-width: 200px;
    margin: 10px auto 20px;
    border-radius: 8px;
  }
</style>
</head>
<body>
<div class="offer-card">
  <h2>Offer a Skill Session</h2>
  <form action="offerserver" method="post" enctype="multipart/form-data">
    <label>Enter Skill Name :</label>
    <input type="text" placeholder="Skill name here" name="skillname">

    <label>Enter Skill Level :</label>
    <select name="skilllevel">
      <option value="">-- Select Level --</option>
      <option value="beginner">Beginner</option>
      <option value="intermediate">Intermediate</option>
      <option value="advanced">Advanced</option>
    </select>

    <label>Enter Session Type :</label>
    <input type="text" placeholder="Session type here" name="sessiontype">

    <label>Enter Description :</label>
    <textarea rows="5" name="description" placeholder="Describe your skill here..."></textarea>

    <label>Enter Date of Session :</label>
    <input type="date" name="date">

    <label>Enter Image related to Skill :</label>
    <input type="file" name="image" id="imageInput" accept="image/*" required>
    <img id="preview">

    <button type="submit">Submit</button>
  </form>
</div>

<script>
  document.getElementById('imageInput').addEventListener('change', function(event) {
    const file = event.target.files[0];
    if (file) {
      const reader = new FileReader();
      reader.onload = function(e) {
        document.getElementById('preview').src = e.target.result;
      };
      reader.readAsDataURL(file);
    }
  });
</script>
</body>
</html>
