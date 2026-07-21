package com.voguestreet.dao;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.voguestreet.bean.OrderItem;

public interface OrderItemDao extends CrudRepository<OrderItem, Integer> {

    List<OrderItem> findByOrderId(Integer orderId);

}