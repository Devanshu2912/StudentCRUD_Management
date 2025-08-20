package com.ncode.student.service;

import java.util.List;

import com.ncode.student.entity.NcodeUserDetails;

public interface NcodeUserDetailsService {
    void save(NcodeUserDetails userDetails);		

    List<NcodeUserDetails> getAll();				//Retrieve all NcodeUserDetails entities details

    NcodeUserDetails getByUsername(String username);	//call the repository to find a user by their username

    void deleteByUsername(String username);		

    boolean validateUser(String username, String password);	//Validate if the provided username and password match a user in the database
}
//This method will call the repository to save and delete the user details to the database.