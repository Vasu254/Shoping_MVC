package com.web.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class ShopController {
	
	@GetMapping("")
	public String indexpage() {
		return "About";
	}
	@GetMapping("/home-page")
	public String Homepage() {
		return "home";
	}
	
	@GetMapping("/login-page")
	public String Loginpage() {
		return "login";
	}
	@GetMapping("/register-page")
	public String register() {
		return "register";
	}
}
