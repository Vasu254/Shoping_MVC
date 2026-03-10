<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Simple Home Page</title>
	<link rel="stylesheet" href="/css/style.css">
</head>
<body>
    <%@ include file="header.jsp" %>
	<p class="msg">${msg}</p>
    
    <h1></h1>
    
    <p>This is a simple home page.</p>
    
    <% 
        // Simple JSP scriptlet to display a message
        String userName = "Guest"; // Default value
        
        // Safe way to get session attribute
        if (session != null && session.getAttribute("user") != null) { 
            userName = (String) session.getAttribute("user"); 
        } 
    %>
    
    <p>Hello, <%= userName %>!</p>
    
    <p>Current date and time: <%= new java.util.Date() %></p>
    
    <hr>
    
    <h3>Navigation</h3>
    <ul>
        <li><a href="/login-page">Login</a></li>
        <li><a href="/register-page">Register</a></li>
        <li><a href="contact.jsp">Contact</a></li>
    </ul>
    
    <hr>
    
    <%@ include file="footer.jsp" %>
</body>
</html>