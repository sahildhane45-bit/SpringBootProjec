package com.voguestreet.dao;

import org.springframework.data.repository.CrudRepository;

import com.voguestreet.bean.Product;

public interface ProductDao extends CrudRepository<Product, Integer>{

}