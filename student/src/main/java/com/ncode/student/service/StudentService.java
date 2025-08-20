package com.ncode.student.service;

import java.util.List;

import com.ncode.student.entity.Student;

public interface StudentService {
	void save(Student student);		

	List<Student> getAll();		//Retrieve all student entities details

	Student getById(Integer id);

	void delete(Student student);
}
//This method will call the repository to save and delete the user details to the database.