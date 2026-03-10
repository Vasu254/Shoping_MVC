<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Simple Index Page</title>
	<link rel="stylesheet" href="/css/style.css">
</head>
<body>
	<%@ include file="index.jsp" %>
	
        <li><a href="/login-page">Login</a></li>
        <li><a href="/register-page">Register</a></li>
    </ul>
    
    <hr>
	<%@ include file="footer.jsp" %>    
</body>
</html>