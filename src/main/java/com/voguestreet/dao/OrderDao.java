package com.voguestreet.dao;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.voguestreet.bean.Order;

public interface OrderDao extends CrudRepository<Order, Integer> {

    List<Order> findByUserId(Integer userId);
    
    Order findById(int id);

}