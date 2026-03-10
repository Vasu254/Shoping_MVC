<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${param.title != null ? param.title : 'My Website'}</title>
    <link rel="stylesheet" href="/style.css">
</head>
<body>
    <div class="site-header">
        <h1>My Website</h1>
        <div class="nav-menu">
            <a href="/home-page">Home</a>
			<a href="/">About</a>
            <a href="/login-page">Login</a>
            <a href="/register-page">Register</a>
            <a href="/shop-page">Shop</a>
            <a href="/Products-page">Product</a>
			<a href="/cart-page">Cart</a>
			<a href="/profile">Profile</a>
        </div>
    </div>
    <main>