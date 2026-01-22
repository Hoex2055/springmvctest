package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.services.AuthenticationSvsc;

@Controller
public class AuthController {

	@Autowired
	AuthenticationSvsc authenticationSvsc;
	
	
	@GetMapping("/login")
	String showLoginPage() {
		
	return "login";
	}
	
	
	
	@PostMapping("/result")
	String doAuthentication(@RequestParam String email,@RequestParam String password, Model model ) {
		
		if(authenticationSvsc.authenticate(email, password)==(null))
		{
			return "login";
		}
		
		model.addAttribute("email",email);
		
		return "endpage";
		
		
		
	}
	

	
	
}
