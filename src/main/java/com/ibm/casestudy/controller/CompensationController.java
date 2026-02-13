package com.ibm.casestudy.controller;

import java.time.YearMonth;
import java.util.List;

import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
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
import com.ibm.casestudy.repository.CompensationRepository;
import com.ibm.casestudy.repository.UserRepository;
import com.ibm.casestudy.service.CompensationService;
import com.ibm.casestudy.specification.CompensationSpecification;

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
    @GetMapping("/searchcompensation")
    public String searchCompensations(
            @RequestParam(required = false) Long userId,
            @RequestParam(required = false) String date,
            @RequestParam(required = false) Double minAmount,
            @RequestParam(required = false) Double maxAmount,
            @RequestParam(required = false) String description,
            @RequestParam(required = false) String type,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "date") String sortBy,
            @RequestParam(defaultValue = "desc") String direction,
            Model model
    ) {

        YearMonth parsedDate = null;
        if (date != null && !date.isEmpty()) {
            parsedDate = YearMonth.parse(date);
        }

        Sort sort = direction.equalsIgnoreCase("asc")
                ? Sort.by(sortBy).ascending()
                : Sort.by(sortBy).descending();

        Pageable pageable = PageRequest.of(page, 10, sort);

        Page<Compensation> compensationPage =
                compensationRepository.findAll(
                        CompensationSpecification.filter(
                                userId, parsedDate, minAmount,
                                maxAmount, description, type
                        ),
                        pageable
                );

        model.addAttribute("compensations", compensationPage.getContent());
        model.addAttribute("users", userRepository.findAll());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", compensationPage.getTotalPages());

        return "searchCompensation";
    }

}

