<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

		<!DOCTYPE html>
		<html>

		<head>
			<meta charset="UTF-8">
			<title>Continue Shopping</title>
			<link rel="stylesheet" href="/css/style.css">
		</head>

		<body>

			<%@ include file="header.jsp" %>

				<h2>Products List</h2>

				<div class="product-container">

					<c:forEach var="p" items="${product}">

						<div class="product-card">

							<img src="images/${p.imagePath}.jpg" alt="Product Image">
							<div class="product-name">${p.id}</div>
							<div class="product-name">${p.pname}</div>
							<div class="price">₹ ${p.price}</div>

							<!-- Correct Add to Cart Link -->
							<a href="/add-to-cart/${p.id}">Add-To-Cart</a>

						</div>

					</c:forEach>

				</div>

				<p><a href="/cart-page">Cart</a></p>

		</body>

		</html>