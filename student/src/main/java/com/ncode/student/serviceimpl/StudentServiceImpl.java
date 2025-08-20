package com.ncode.student.serviceimpl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ncode.student.entity.Student;
import com.ncode.student.repository.StudentRepository;
import com.ncode.student.service.StudentService; 

@Service
public class StudentServiceImpl implements StudentService {		
	@Autowired
	StudentRepository studentRepository;		//interact with the database through the repository.

	@Override
	public void save(Student student) {
		if (student.getId() == null) {	//if student details are match with db it moves to else method otherwise move to student.java page..
			studentRepository.save(student);
		} else {						//update existing field and save updated field
			Student staffUpdate = studentRepository.findById(student.getId()).get();
			staffUpdate.setName(student.getName());
			staffUpdate.setRollNo(student.getRollNo());
			staffUpdate.setEmailId(student.getEmailId());
			studentRepository.save(staffUpdate);
		}
	}

	@Override
	public List<Student> getAll() {
		return studentRepository.findAll();	//using findAll() method to fetch all Student entities from the database.
	}

	@Override
	public Student getById(Integer id) {	// find the student by their ID. If the student is not found, it throws an exception.
		return studentRepository.findById(id).get();

	}

	@Override
	public void delete(Student student) {
		studentRepository.delete(student);		//call repository to remove the student from the database.
	}
}
