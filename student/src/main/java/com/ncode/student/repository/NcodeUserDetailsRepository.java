package com.ncode.student.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;	//provides CRUD operations out of the box
import org.springframework.stereotype.Repository;

import com.ncode.student.entity.NcodeUserDetails;

@Repository
public interface NcodeUserDetailsRepository extends JpaRepository<NcodeUserDetails, Integer>{
	Optional<NcodeUserDetails> findByUsername(String username);		// finds an NcodeUserDetails entity based on the username field
}
