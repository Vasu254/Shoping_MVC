package com.web.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.web.model.Product;
import com.web.service.ProductService;

@Controller
public class ProductController {
	@Autowired
	ProductService productService;

	@GetMapping("/Products-page")
	public String getProductpage(Model model) {

		List<Product> product = productService.getallProducts();
		model.addAttribute("product", product);
		return "ProductDetails";
	}

	@GetMapping("/shop-page")
	public String shoppage(Model model) {
		List<Product> product = productService.getallProducts();
		model.addAttribute("product", product);
		return "shop";
	}

	@GetMapping("/cart-page")
	public String getCart(Model model) {
		List<Product> cartproduct = productService.getCart();
		model.addAttribute("cartproduct", cartproduct);
		double totalBill = productService.getTotalBill();
		model.addAttribute("totalBill", totalBill);
		return "cart";
	}

	@GetMapping("/add-to-cart/{id}")
	public String addtocart(@PathVariable int id, Model model) {
		Product isaddedtocart = productService.addtocart(id);
		if (isaddedtocart != null) {
			model.addAttribute("msg", isaddedtocart.getPname() + "added to cart Succesfully.....");
		}
		List<Product> product = productService.getallProducts();
		model.addAttribute("product", product);
//		return "shop"; //redirect:shop
		return "redirect:/shop-page";
	}

	@GetMapping("/remove-cart/{id}")
	public String removeCart(@PathVariable int id) {

		productService.removeFromCart(id);

		return "redirect:/cart-page";
	}
}
