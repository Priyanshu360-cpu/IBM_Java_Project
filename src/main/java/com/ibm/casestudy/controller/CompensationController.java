package com.ibm.casestudy.controller;

import java.time.YearMonth;
import java.util.Collections;
import java.util.List;
import java.util.Optional;

import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ibm.casestudy.dto.CompensationDTO;
import com.ibm.casestudy.dto.MonthlyCompensationDTO;
import com.ibm.casestudy.exception.DuplicateSalaryException;
import com.ibm.casestudy.model.Compensation;
import com.ibm.casestudy.repository.CompensationRepository;
import com.ibm.casestudy.repository.EmployeeRepository;
import com.ibm.casestudy.service.CompensationService;

@Controller
@RequestMapping("/compensation")
public class CompensationController {
	@Autowired
	private CompensationService service;
    @Autowired
    private CompensationRepository compensationRepository;
    @Autowired
    private EmployeeRepository userRepository;

	@GetMapping("/")
	public String show(@RequestParam("id") Long id, Model model) {

	    List<Compensation> list = service.getCompensationByUserId(id);

	    model.addAttribute("compensation", list);
	    model.addAttribute("compensationDTO", new CompensationDTO());
	    model.addAttribute("userId", id); 

	    return "compensationView";
	}

	
	@PostMapping("/add")
	public String addCompensation(
	        @Valid @ModelAttribute("compensationDTO") CompensationDTO dto,
	        BindingResult result,
	        Model model) {

	    if (result.hasErrors()) {
	        model.addAttribute("compensation", service.getCompensationByUserId(dto.getUserId()));
	        model.addAttribute("userId", dto.getUserId());
	        return "compensationView";
	    }

	    try {
	        service.addCompensation(dto);
	    } catch (DuplicateSalaryException ex) {
	        model.addAttribute("compensation", service.getCompensationByUserId(dto.getUserId()));
	        model.addAttribute("userId", dto.getUserId());
	        model.addAttribute("salaryError", ex.getMessage());
	        return "compensationView"; 
	    }
	    return "redirect:/compensation/?id=" + dto.getUserId()+"&success=true";
	}

	@PostMapping("/edit")
	public String editCompensation(
	        @Valid @ModelAttribute("compensationDTO") CompensationDTO dto,
	        BindingResult result,
	        Model model) {

	    if (result.hasErrors()) {
	        System.out.println("Validation errors occurred:");
	        result.getFieldErrors().forEach(error -> {
	            System.out.println("Field: " + error.getField() + ", Rejected Value: " 
	                               + error.getRejectedValue() + ", Message: " + error.getDefaultMessage());
	        });

	        result.getGlobalErrors().forEach(error -> {
	            System.out.println("Global Error: " + error.getObjectName() + ", Message: " + error.getDefaultMessage());
	        });

	        Optional<Compensation> compensation = service.getCompensationById(dto.getId());
	        compensation.ifPresent(c -> model.addAttribute("compensation", c));
	        model.addAttribute("compensationId", dto.getId());

	        return "editCompensation";
	    }

	    try {
	        service.EditCompensation(dto.getId(), dto);
	    } catch (DuplicateSalaryException ex) {
	        Optional<Compensation> compensation = service.getCompensationById(dto.getId());
	        compensation.ifPresent(c -> model.addAttribute("compensation", c));
	        model.addAttribute("compensationId", dto.getId());
	        model.addAttribute("salaryError", ex.getMessage());

	        return "editCompensation";
	    }

	    return "redirect:/compensation/searchcompensation/?editsuccess=true";
	}



	@GetMapping("/compensation-edit")
	public String EditScreen(@RequestParam("id") Long id, Model model) {
	    Optional<Compensation> compensationOpt = service.getCompensationById(id);

	    if (compensationOpt.isPresent()) {
	        Compensation compensation = compensationOpt.get();

	        CompensationDTO dto = new CompensationDTO();
	        dto.setId(compensation.getCompensationId());
	        dto.setAmount(compensation.getAmount());
	        dto.setType(compensation.getType());
	        dto.setDate(compensation.getDate());
	        dto.setDescription(compensation.getDescription());
	        dto.setUserId(compensation.getUser().getId());

	        model.addAttribute("compensationDTO", dto);  
	    } else {
	        return "redirect:/";
	    }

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

