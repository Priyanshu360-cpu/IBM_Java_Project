package com.ibm.casestudy.controller;

import java.util.List;

import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.ibm.casestudy.dto.CompensationDTO;
import com.ibm.casestudy.dto.UserDTO;
import com.ibm.casestudy.model.Compensation;
import com.ibm.casestudy.service.CompensationService;

@Controller

public class CompensationController {
	@Autowired
	private CompensationService service;

	@GetMapping("/compensation")
	public String show(Model model) {
		List<Compensation> compensation = service.getAllCompensation();
		model.addAttribute("compensation", compensation);
		model.addAttribute("compensationDTO", new CompensationDTO());
		return "compensationView";

	}
	
	
	@GetMapping("/Employement ") 

	@PostMapping("/compensation/add")
	public String addCompensation(@Valid @ModelAttribute("CompensationDTO") CompensationDTO compensationDTO, BindingResult result, Model model) {
		if (result.hasErrors()) {
			model.addAttribute("Compensation", service.getAllCompensation());
			return "compensationView";
		}
		service.addUser(new CompensationDTO());
		return "redirect:/compensation";
	}

}
