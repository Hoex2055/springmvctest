package com.services;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.Employee;
import com.repository.EmployeeRepository;

@Service
public class AuthenticationImpl implements AuthenticationSvsc {

	@Autowired
	EmployeeRepository employeeRepository;
	
	
	
	@Override
	public Employee authenticate(String email, String password) {

		
		return employeeRepository.findByEmailIDAndPassword(email,  password);
		
		
		
			}

}
