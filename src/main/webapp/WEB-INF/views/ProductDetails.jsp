<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

		<!DOCTYPE html>
		<html>

		<head>
			<meta charset="UTF-8">
			<title>Product Details</title>
			<link rel="stylesheet" href="/css/style.css">

			
		</head>

		<body>

			<%@ include file="header.jsp" %>

				<h2>Product List</h2>

				<div class="product-container">

					<c:forEach var="p" items="${product}">
						<div class="product-card">
							<img src="images/${p.imagePath}.jpg" alt="Product Image">
							<div class="product-name">${p.pname}</div>
							<div class="category">${p.category}</div>
							<div class="price">₹ ${p.price}</div>

						</div>

					</c:forEach>

				</div>

		</body>

		</html>