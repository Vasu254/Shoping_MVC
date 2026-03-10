package com.web.service;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.web.dao.CustomerDao;
import com.web.model.Customer;

@Service
public class CustomerService {
	@Autowired
	CustomerDao dao;

	public void addCustomer(Customer customer) {
		dao.save(customer);
		System.out.println("customer Detalis Added Details");
	}

	public List<Customer> verifLogin(String username, String password) {
		return dao.findAll();
	}

	public void updateCustomer(Customer customer) {
		dao.save(customer);
	}

}	

