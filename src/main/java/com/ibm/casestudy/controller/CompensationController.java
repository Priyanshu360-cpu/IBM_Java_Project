package com.ibm.casestudy.controller;

import java.time.LocalDate;
import java.time.YearMonth;
import java.util.Collections;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ibm.casestudy.dto.CompensationDTO;
import com.ibm.casestudy.dto.MonthlyCompensationDTO;
import com.ibm.casestudy.model.Compensation;
import com.ibm.casestudy.repository.CompensationRepository;
import com.ibm.casestudy.repository.UserRepository;
import com.ibm.casestudy.service.CompensationService;

@Controller

public class CompensationController {
	@Autowired
	private CompensationService service;
    @Autowired
    private CompensationRepository compensationRepository;
    @Autowired
    private UserRepository userRepository;

	@GetMapping("/compensation")
	public String show(@RequestParam("id") Long id, Model model) {

	    List<Compensation> list = service.getCompensationByUserId(id);

	    model.addAttribute("compensation", list);
	    model.addAttribute("compensationDTO", new CompensationDTO());
	    model.addAttribute("userId", id); 

	    return "compensationView";
	}

	
	@PostMapping("/compensation/add")
	public String addCompensation(
	        @ModelAttribute("compensationDTO") CompensationDTO dto) {

	    service.addCompensation(dto);
	    return "redirect:/compensation?id=" + dto.getUserId();
	}
	@PostMapping("/compensation/edit")
	public String editCompensation(@ModelAttribute("compensationDTO") CompensationDTO dto,@RequestParam("id") Long id) {
		service.EditCompensation(id,dto);
		return "home";
	}
	@GetMapping("/compensation-edit")
	public String EditScreen(@RequestParam("id") Long id,Model model) {
		Optional<Compensation> compensation=service.getCompensationById(id);
		model.addAttribute("compensationId",id);
		model.addAttribute("compensation",compensation.get());
		return "editCompensation";
	}
	@GetMapping("/searchcompensation")
	public String searchCompensations(
	        @RequestParam(required = false) Long userId,
	        @RequestParam(required = false) String date,
	        @RequestParam(required = false) String fromDate,
	        @RequestParam(required = false) String toDate,
	        @PageableDefault(size = 5) Pageable pageable,
	        Model model
	) {

	    YearMonth start = null;
	    YearMonth end = null;

	    if (date != null && !date.isEmpty()) {
	        start = YearMonth.parse(date);
	        end = start;
	    }

	    if (fromDate != null && !fromDate.isEmpty() &&
	        toDate != null && !toDate.isEmpty()) {

	        start = YearMonth.parse(fromDate);
	        end = YearMonth.parse(toDate);
	    }

	    Page<MonthlyCompensationDTO> page =
	            compensationRepository.findMonthlySummary(
	                    userId, start, end, pageable);

	    model.addAttribute("summaryPage", page);
	    model.addAttribute("summaryList", page.getContent());
	    model.addAttribute("users", userRepository.findAll());

	    return "searchCompensation";
	}
	@GetMapping("/details")
	public String getCompensationDetails(
	        @RequestParam Long userId,
	        @RequestParam String month, 
	        Model model) {

	    if (userId == null || month == null || month.isEmpty()) {
	        model.addAttribute("compensations", Collections.emptyList());
	        return "compensationDetails";
	    }

	    YearMonth yearMonth = YearMonth.parse(month);
	    System.out.println(yearMonth);
	    List<Compensation> compensations = service.findByUserAndMonth(userId, yearMonth);
	    System.out.println(compensations);
	    model.addAttribute("compensations", compensations);
	    return "compensationDetails"; 
	}



}

