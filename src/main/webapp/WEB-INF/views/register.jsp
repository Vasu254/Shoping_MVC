<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Page</title>
	<link rel="stylesheet" href="/css/style.css">
</head>
<body>
	<%@ include file="header.jsp" %>
    <h2>Registration Form</h2>
    <form action="/verifyregister" method="POST">
        
        
        <label>Name:</label><br>
        <input type="text" name="name" id="name" required><br><br>
        
        <label>Address:</label><br>
        <textarea name="address" rows="3" cols="20" id="address" required></textarea><br><br>
        
        <label>Pincode:</label><br>
        <input type="text" name="pincode" id="pincode" required><br><br>
        
        <label>Username:</label><br>
        <input type="text" name="username" id="username"><br><br>
        
        <label>Password:</label><br>
        <input type="password" name="password" id="password" required><br><br>
        
        
        
        <button>Submit</button>
        <input type="reset" value="Clear">
    </form>
    
    <br>
    <p>Already have an account? <a href="/login-page">Login here</a></p>
	<%@ include file="footer.jsp" %>
</body>
</html>