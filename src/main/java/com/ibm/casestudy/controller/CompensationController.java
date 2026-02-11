package com.ibm.casestudy.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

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
        model.addAttribute("compensationDTO", new UserDTO());
        return "compensationView";
    }
}
