package com.ncode.student.serviceimpl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ncode.student.entity.NcodeUserDetails;
import com.ncode.student.repository.NcodeUserDetailsRepository;
import com.ncode.student.service.NcodeUserDetailsService;

@Service
public class NcodeUserDetailsServiceImpl implements NcodeUserDetailsService {

    @Autowired
    private NcodeUserDetailsRepository userDetailsRepository;	//interact with the database through the repository

    @Override
    public void save(NcodeUserDetails userDetails) {		//Save or update a user detail entity.
        userDetailsRepository.save(userDetails);
    }

    @Override
    public List<NcodeUserDetails> getAll() {			//Retrieve all user details.
        return userDetailsRepository.findAll();			//findAll() method fetch all entities from the database
    }

    @Override
    public NcodeUserDetails getByUsername(String username) {
        Optional<NcodeUserDetails> userDetailsOpt = userDetailsRepository.findByUsername(username);
        return userDetailsOpt.orElse(null);
    }
    //Calls the repository's findByUsername method to find a user by their username. 
    //If the user is found, it returns the user details; otherwise, it returns null.

    @Override
    public void deleteByUsername(String username) {
        Optional<NcodeUserDetails> userDetailsOpt = userDetailsRepository.findByUsername(username);
        userDetailsOpt.ifPresent(userDetailsRepository::delete);
    }
    //Interacts with the repository to remove the user.

    @Override
    public boolean validateUser(String username, String password) {
        Optional<NcodeUserDetails> userDetailsOpt = userDetailsRepository.findByUsername(username);
        if (userDetailsOpt.isPresent()) {
            NcodeUserDetails userDetails = userDetailsOpt.get();
            return userDetails.getPassword().equals(password); // Assuming the password is stored in plain text
        }
        //Interacts with the repository to check username and password match...
        return false;
    }
}

