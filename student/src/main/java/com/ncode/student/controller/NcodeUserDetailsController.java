package com.ncode.student.controller;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.ncode.student.entity.NcodeUserDetails;
import com.ncode.student.service.NcodeUserDetailsService;

@Controller
@RequestMapping("/users")
public class NcodeUserDetailsController {

    @Autowired
    private NcodeUserDetailsService userDetailsService;

    @GetMapping
    public String listUsers(Model model) {
        model.addAttribute("users", userDetailsService.getAll());
        return "userList";
    }

    @GetMapping("/add")
    public String addUserForm(Model model) {
        model.addAttribute("userDetails", new NcodeUserDetails());
        return "userForm";
    }

    @PostMapping("/add")
    public String addUser(@ModelAttribute NcodeUserDetails userDetails) {
        userDetailsService.save(userDetails);
        return "redirect:/users";
    }

    @GetMapping("/edit/{username}")
    public String editUserForm(@PathVariable("username") String username, Model model) {
        NcodeUserDetails userDetails = userDetailsService.getByUsername(username);
        model.addAttribute("userDetails", userDetails);
        return "userForm";
    }

    @PostMapping("/edit")
    public String editUser(@ModelAttribute NcodeUserDetails userDetails) {
        userDetailsService.save(userDetails);
        return "redirect:/users";
    }

    @GetMapping("/delete/{username}")
    public String deleteUser(@PathVariable("username") String username) {
        userDetailsService.deleteByUsername(username);
        return "redirect:/users";
    }
}

