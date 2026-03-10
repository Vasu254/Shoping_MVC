package com.web.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.web.dao.ProductDao;
import com.web.model.Product;

@Service
public class ProductService {

	@Autowired
	ProductDao productDao;
	List<Product> productCartList;

	public ProductService() {
		if (productCartList == null) {
			productCartList = new ArrayList<>();
		}

	}

	public List<Product> getallProducts() {
		List<Product> product = productDao.findAll();
		for (Product product2 : product) {
			String pname = product2.getPname();
			String[] split = pname.split(" ");
			product2.setImagePath(split[0].toLowerCase());

		}
		return product;
	}

	public Product addtocart(int id) {
		Product product = productDao.getById(id);
		productCartList.add(product);
		return product;
	}
	public List<Product> getCart() {
		return productCartList;
	}

	public double getTotalBill() {
		double totalBill=0;
		for (Product product : productCartList) {
			totalBill += product.getPrice();
		}
		
		
		return totalBill;
	}

	public void removeFromCart(int id) {
		productCartList.removeIf(p -> p.getId() == id);
	}

}
