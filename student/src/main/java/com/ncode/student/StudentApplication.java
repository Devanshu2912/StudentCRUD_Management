package com.ncode.student;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication					// annotation introduced in Spring Boot -is placed on main class 
public class StudentApplication {

	public static void main(String[] args) {
		SpringApplication.run(StudentApplication.class, args);		// launch the spring boot application..
	}

}
