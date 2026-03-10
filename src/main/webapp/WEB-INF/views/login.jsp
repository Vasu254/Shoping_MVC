<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

		<!DOCTYPE html>
		<html>

		<head>
			<meta charset="UTF-8">
			<title>Login Page</title>

			<link rel="stylesheet" href="/css/style.css">


		</head>

		<body>

			<%@ include file="header.jsp" %>

				<!-- If already logged in -->
				<c:if test="${not empty sessionScope.customer}">
					<h3 style="text-align:center;color:green;">
						Welcome ${sessionScope.customer.name}
					</h3>
				</c:if>

				<div class="container">

					<h2>Login Form</h2>

					<form action="/verifylogin" method="POST">

						<label>Username</label>
						<input type="text" name="username" required>

						<label>Password</label>
						<input type="password" name="password" required>

						<button type="submit">Login</button>
						<input type="reset" value="Clear">

					</form>

					<p class="msg">${msg}</p>

				</div>

				<%@ include file="footer.jsp" %>

		</body>

		</html>