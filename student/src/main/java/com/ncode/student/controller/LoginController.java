package com.ncode.student.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;

import com.ncode.student.entity.LoginForm;
import com.ncode.student.entity.Student;
import com.ncode.student.service.NcodeUserDetailsService;
import com.ncode.student.service.StudentService;

@Controller
public class LoginController {

	@Autowired		//It tells Spring to automatically provide the required bean instance.
	StudentService studentService;
	
	@Autowired
	NcodeUserDetailsService ncodeUserDetailsService;
	
    @GetMapping("/")
    public ModelAndView showLoginForm() {
        ModelAndView mav = new ModelAndView("login");		//Used to return both model data and view name
        mav.addObject("loginForm", new LoginForm()); 		//connect with LoginForm.java
        return mav;
    }

    @PostMapping("/login")
    public ModelAndView processLogin(@ModelAttribute LoginForm loginForm) {
        ModelAndView mav = new ModelAndView("login"); 
       
        
        boolean isValidated =ncodeUserDetailsService.validateUser(loginForm.getUsername(), loginForm.getPassword());
        if (isValidated) {
            mav.setViewName("index");				//Sets the view to "index" if the login is successful.
            List<Student> studentList = studentService.getAll();		//Retrieves all list >studentService>student.java
    		mav.addObject("students", studentList);		//actual data being added to the model
        } else {
            mav.addObject("errorMessage", "Invalid username or password");		//adds error message
        }
        return mav;
    }
    
    @GetMapping("/logout")
    public ModelAndView logout() {
        ModelAndView mav = new ModelAndView("login");			//Used to return both model data and the view name
        mav.addObject("loginForm", new LoginForm());
        mav.addObject("logoutMessage", "You have been logged out successfully.");		//adds logout message
        return mav;
    }


}
