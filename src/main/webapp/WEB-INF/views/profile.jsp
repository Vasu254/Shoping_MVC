<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

		<!DOCTYPE html>
		<html>

		<head>
			<meta charset="UTF-8">
			<title>Customer Profile</title>

			<style>
				body {
					font-family: Arial;
					background-color: #f2f2f2;
				}

				.container {
					width: 450px;
					margin: auto;
					margin-top: 40px;
					background: white;
					padding: 20px;
					border-radius: 8px;
					box-shadow: 0 0 10px gray;
				}

				h2 {
					text-align: center;
				}

				label {
					font-weight: bold;
				}

				input {
					width: 100%;
					padding: 8px;
					margin-top: 5px;
					margin-bottom: 12px;
				}

				button {
					width: 100%;
					padding: 10px;
					background: green;
					color: white;
					border: none;
					cursor: pointer;
				}
			</style>

		</head>

		<body>

			<div class="container">

				<h2>Customer Profile</h2>

				<!-- Display Details -->
				<label>ID</label>
				<input type="text" value="${customer.id}" readonly>

				<label>Name</label>
				<input type="text" value="${customer.name}" readonly>

				<label>Address</label>
				<input type="text" value="${customer.address}" readonly>

				<label>Pincode</label>
				<input type="text" value="${customer.pincode}" readonly>

				<label>Username</label>
				<input type="text" value="${customer.username}" readonly>

				<hr>

				<h2>Update Profile</h2>

				<form action="updateCustomer" method="post">

					<input type="hidden" name="id" value="${customer.id}">

					<label>Name</label>
					<input type="text" name="name" value="${customer.name}">

					<label>Address</label>
					<input type="text" name="address" value="${customer.address}">

					<label>Pincode</label>
					<input type="text" name="pincode" value="${customer.pincode}">

					<label>Username</label>
					<input type="text" name="username" value="${customer.username}">

					<label>Password</label>
					<input type="password" name="password" value="${customer.password}">

					<button type="submit">Update Profile</button>

				</form>

			</div>

		</body>

		</html>