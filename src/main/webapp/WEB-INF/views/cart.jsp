<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

		<!DOCTYPE html>
		<html>

		<head>
			<meta charset="UTF-8">
			<title>Cart Page</title>

			<style>
				/* Body */
				body {
					background: #f4f6f9;
					font-family: Arial;
				}

				/* Heading */
				h2 {
					text-align: center;
					color: #0d6efd;
					margin-top: 20px;
				}

				/* Table */
				table {
					width: 85%;
					margin: 30px auto;
					border-collapse: collapse;
					background: white;
					border-radius: 12px;
					overflow: hidden;
					box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
				}

				/* Table Header */
				table th {
					background: #0d6efd;
					color: white;
					padding: 14px;
				}

				/* Table Data */
				table td {
					padding: 12px;
					text-align: center;
					border-bottom: 1px solid #eee;
				}

				/* Row Hover */
				table tr:hover {
					background: #f1f3f6;
				}

				/* Product Image */
				table img {
					border-radius: 8px;
					transition: 0.3s;
				}

				table img:hover {
					transform: scale(1.1);
				}

				/* Remove Button */
				.remove-btn {
					background: #dc3545;
					color: white;
					padding: 6px 12px;
					border-radius: 6px;
					text-decoration: none;
				}

				.remove-btn:hover {
					background: #b02a37;
				}

				/* Total Bill */
				h3 {
					text-align: center;
					color: #198754;
				}

				/* Buy Button */
				.buy-btn {
					display: block;
					width: 200px;
					margin: 20px auto;
					text-align: center;
					background: #198754;
					color: white;
					padding: 12px;
					border-radius: 8px;
					text-decoration: none;
					font-size: 18px;
				}

				.buy-btn:hover {
					background: #146c43;
				}
			</style>
		</head>

		<body>

			<%@ include file="header.jsp" %>

				<h2>Cart Products</h2>

				<table>
					<tr>
						<th>Image</th>
						<th>Name</th>
						<th>Category</th>
						<th>Price</th>
						<th>Remove</th>
					</tr>

					<c:forEach var="p" items="${cartproduct}">
						<tr>
							<td><img src="images/${p.imagePath}.jpg" width="80"></td>
							<td>${p.pname}</td>
							<td>${p.category}</td>
							<td>₹ ${p.price}</td>
							<td><a href="/remove-cart/${p.id}" class="remove-btn">Remove</a></td>
						</tr>
					</c:forEach>

				</table>

				<h3>Total Bill: ₹ ${totalBill}</h3>

				<a href="/shop-page" class="buy-btn">Continue Shopping</a>

				<%@ include file="footer.jsp" %>

		</body>

		</html>