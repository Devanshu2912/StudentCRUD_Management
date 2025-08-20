package com.ncode.student.controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;

import com.ncode.student.entity.Student;
import com.ncode.student.service.StudentService; 

@Controller
public class StudentController {
	@Autowired
	StudentService studentService;

	@GetMapping("/index")
	public ModelAndView getAllStudents() {
		System.out.println("test");
		ModelAndView mav = new ModelAndView("index");			//Used to return both model data and the view name
		List<Student> studentList = studentService.getAll(); 		//get all >studentService >Student.java
		mav.addObject("students", studentList);					//connect with student.java
		return mav;
	}

	@GetMapping("/add-student")					//displays add_student view
	public ModelAndView addStudent() {
		System.out.println("addStudent");
		ModelAndView mav = new ModelAndView("add_student");
		mav.addObject("command", new Student());		//add new student
		return mav;
	}

	@PostMapping("/save-student")
	public String saveStaff(@ModelAttribute Student student) {
		System.out.println("saveStaff");
		studentService.save(student);		//save student data and
		return "redirect:/index";			//redirect to index
	}

	@GetMapping("/student-update/{id}")							//Retrieves the student by ID
	public ModelAndView getStaff(@PathVariable("id") Integer id) {
		System.out.println("getStaff");
		ModelAndView mav = new ModelAndView("add_student");		//dispay add_student
		Student student = studentService.getById(id);
		mav.addObject("command", student);						//edit student view
		return mav;
	}

	@GetMapping("/student-delete/{id}")						//delete the student by id
	public String deleteStaff(@PathVariable("id") Integer id) {
		System.out.println("deleteStaff");
		Student deleteStaff = studentService.getById(id);
		studentService.delete(deleteStaff);
		return "redirect:/index";					//redirect to index
	}
}
