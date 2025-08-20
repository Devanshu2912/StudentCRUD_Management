package com.ncode.student.repository;

import org.springframework.data.jpa.repository.JpaRepository;	//provides CRUD operations out of the box

import com.ncode.student.entity.Student; 
public interface StudentRepository extends JpaRepository<Student, Integer> {

}
