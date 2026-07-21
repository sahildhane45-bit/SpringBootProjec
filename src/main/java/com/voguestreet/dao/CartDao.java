package com.voguestreet.dao;

import java.util.List;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.voguestreet.bean.Cart;

@Repository
public interface CartDao extends CrudRepository<Cart, Integer> {

    List<Cart> findByUserId(Integer userId);

    Cart findByUserIdAndProductIdAndSize(Integer userId,
                                         Integer productId,
                                         String size);
}