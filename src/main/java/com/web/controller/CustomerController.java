package com.web.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.web.model.Customer;
import com.web.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController {
	@Autowired
	CustomerService service;

	@PostMapping("/verifyregister")
	public String addCustomer(@ModelAttribute Customer customer) {
		service.addCustomer(customer);

		return "login";
	}

	@PostMapping("/verifylogin")
	public String verifyLogin(String username, String password, Model model, HttpSession session) {

		List<Customer> cus = service.verifLogin(username, password);

		for (Customer customer : cus) {

			if (customer.getUsername().equals(username) && customer.getPassword().equals(password)) {

				System.err.println("Login Details Are correct");

				// ---- SESSION SET ----
				session.setAttribute("customer", customer);
				session.setAttribute("username", username);

				model.addAttribute("msg", "User Login Successfully");

				return "home";
			}
		}

		System.err.println("Login Details Are Incorrect");
		model.addAttribute("msg", "User Login Failed");

		return "login";
	}

//	@GetMapping("/profile")
//	public String Profile(Model model) {
//		Customer customer = service.getCustomerByid(id);
//		model.addAttribute("customer" + customer);
//
//		return "profile";
//	}
//
//	@PostMapping("/updateCustomer")
//	public String updateCustomer(Customer customer) {
//		service.updateCustomer(customer);
//		return "redirect:/profile";
//	}
}
