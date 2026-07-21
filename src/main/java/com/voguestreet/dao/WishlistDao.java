package com.voguestreet.dao;

import java.util.List;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.voguestreet.bean.Wishlist;

@Repository
public interface WishlistDao extends CrudRepository<Wishlist, Integer>{

    List<Wishlist> findByUserId(Integer userId);

    Wishlist findByUserIdAndProductId(Integer userId,Integer productId);

}