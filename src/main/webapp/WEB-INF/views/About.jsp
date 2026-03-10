<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<!DOCTYPE html>
	<html>

	<head>
		<meta charset="UTF-8">
		<title>About Us</title>

		<link rel="stylesheet" href="/css/style.css">

		<style>
			/* Extra colorful design for About Page */

			.about-container {
				width: 90%;
				margin: auto;
				margin-top: 20px;
			}

			/* Banner */
			.about-banner {
				background: linear-gradient(to right, #ff7e5f, #feb47b);
				color: white;
				padding: 40px;
				border-radius: 12px;
				text-align: center;
			}

			/* Category cards */
			.category-grid {
				display: grid;
				grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
				gap: 20px;
				margin-top: 30px;
			}

			.category-card {
				background: white;
				padding: 20px;
				border-radius: 12px;
				text-align: center;
				box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
				transition: 0.3s;
			}

			.category-card:hover {
				transform: scale(1.05);
			}

			/* Discount badge */
			.discount {
				background: #ff4757;
				color: white;
				padding: 5px 12px;
				border-radius: 20px;
				font-size: 14px;
				display: inline-block;
				margin-top: 10px;
			}

			.category-title {
				font-size: 20px;
				margin-top: 10px;
				font-weight: bold;
			}

			.category-desc {
				color: #666;
				margin-top: 8px;
			}
		</style>
	</head>

	<body>

		<%@ include file="header.jsp" %>

			<div class="about-container">

				<!-- Banner -->
				<div class="about-banner">
					<h1>Welcome to My Shopping Website</h1>
					<p>Best Electronics | Best Prices | Fast Delivery</p>
				</div>

				<br>

				<h2>About Our Store</h2>

				<p style="text-align:center; font-size:18px;">
					This website provides high-quality electronic products such as laptops, mobiles, CPUs, GPUs, and
					accessories.
					We offer the best discounts and secure online shopping experience.
				</p>

				<!-- Categories -->
				<div class="category-grid">

					<div class="category-card">
						<h3 class="category-title">Laptops</h3>
						<p class="category-desc">High performance laptops for students and developers.</p>
						<span class="discount">30% OFF</span>
					</div>

					<div class="category-card">
						<h3 class="category-title">Mobiles</h3>
						<p class="category-desc">Latest smartphones with best features.</p>
						<span class="discount">25% OFF</span>
					</div>

					<div class="category-card">
						<h3 class="category-title">CPU Processors</h3>
						<p class="category-desc">Fast processors for gaming and programming.</p>
						<span class="discount">20% OFF</span>
					</div>

					<div class="category-card">
						<h3 class="category-title">Graphics Cards (GPU)</h3>
						<p class="category-desc">Best GPUs for gaming and AI projects.</p>
						<span class="discount">35% OFF</span>
					</div>
					<div class="category-card">
						<h3 class="category-title">Graphics Cards (GPU)</h3>
						<p class="category-desc">Best GPUs for gaming and AI projects.</p>
						<span class="discount">35% OFF</span>
					</div>

					<div class="category-card">
						<h3 class="category-title">Accessories</h3>
						<p class="category-desc">Keyboard, Mouse, Headphones and more.</p>
						<span class="discount">40% OFF</span>
					</div>

					<div class="category-card">
						<h3 class="category-title">Gaming Products</h3>
						<p class="category-desc">Gaming keyboards, monitors and controllers.</p>
						<span class="discount">50% OFF</span>
					</div>
					<div class="category-card">
						<h3 class="category-title">Accessories</h3>
						<p class="category-desc">Keyboard, Mouse, Headphones and more.</p>
						<span class="discount">40% OFF</span>
					</div>

				</div>

				<br><br>

				<h2 style="color:#198754;">Festival Special Offers</h2>

				<p style="text-align:center; font-size:18px;">
					Big sale on all electronics. Limited time discounts available. Buy now and save more!
				</p>

			</div>

			<%@ include file="footer.jsp" %>

	</body>

	</html>