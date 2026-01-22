package com.services;

import com.entity.Employee;

public interface AuthenticationSvsc {
	Employee authenticate(String email,String password);
	
}
