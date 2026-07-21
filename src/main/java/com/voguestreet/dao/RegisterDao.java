package com.voguestreet.dao;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.voguestreet.bean.Register;

@Repository
public interface RegisterDao extends CrudRepository<Register, Integer> {

    Register findByEmailAndPassword(String email, String password);
    
    Register findByEmail(String email);

}
