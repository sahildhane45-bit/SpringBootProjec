package com.voguestreet.dao;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.voguestreet.bean.Contact;

@Repository
public interface ContactDao extends CrudRepository<Contact, Integer>{
	
	long countByStatus(String status);


}
