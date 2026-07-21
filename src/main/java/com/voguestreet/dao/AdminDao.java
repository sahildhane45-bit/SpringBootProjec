package com.voguestreet.dao;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.voguestreet.bean.Admin;

@Repository
public interface AdminDao extends CrudRepository<Admin, Integer> {

    Admin findByEmailAndPassword(String email, String password);

}
