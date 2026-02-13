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
import org.springframework.web.bind.annotation.RequestParam;

import com.ibm.casestudy.dto.CompensationDTO;
import com.ibm.casestudy.dto.CompensationSearchDTO;
import com.ibm.casestudy.dto.UserDTO;
import com.ibm.casestudy.model.Compensation;
import com.ibm.casestudy.service.CompensationService;

@Controller

public class CompensationController {
	@Autowired
	private CompensationService service;

	@GetMapping("/compensation")
	public String show(@RequestParam("id") Long id, Model model) {

	    List<Compensation> list = service.getCompensationByUserId(id);

	    model.addAttribute("compensation", list);
	    model.addAttribute("compensationDTO", new CompensationDTO());
	    model.addAttribute("userId", id);   // rename for clarity

	    return "compensationView";
	}

	
	@PostMapping("/compensation/add")
	public String addCompensation(
	        @ModelAttribute("compensationDTO") CompensationDTO dto) {

	    service.addCompensation(dto);

	    // redirect back to same user's compensation page
	    return "redirect:/compensation?id=" + dto.getUserId();
	}
}

