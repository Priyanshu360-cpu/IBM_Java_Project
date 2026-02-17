package com.ibm.casestudy.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.ibm.casestudy.dto.SearchDto;
import com.ibm.casestudy.dto.EmployeeDTO;
import com.ibm.casestudy.service.EmployeeService;

@Controller
@RequestMapping("/")
public class HomeController {
	private EmployeeService userService;
	public HomeController(EmployeeService userService) {
		this.userService = userService;
	}
	
	@GetMapping
	public String showHomePage() {
		return "home";
	}	
}
