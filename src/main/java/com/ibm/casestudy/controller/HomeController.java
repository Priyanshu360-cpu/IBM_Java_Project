package com.ibm.casestudy.controller;


import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;


import com.ibm.casestudy.service.EmployeeService;

@Controller
@RequestMapping("/")
public class HomeController {
	private EmployeeService employeeService;
	public HomeController(EmployeeService employeeService) {
		this.employeeService = employeeService;
	}
	
	@GetMapping
	public String showHomePage() {
		return "home";
	}	
}
