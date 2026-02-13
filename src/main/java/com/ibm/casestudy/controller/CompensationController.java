package com.ibm.casestudy.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ibm.casestudy.dto.CompensationDTO;
import com.ibm.casestudy.model.Compensation;
import com.ibm.casestudy.service.CompensationService;

@Controller
public class CompensationController {

    @Autowired
    private CompensationService service;

    // ==============================
    // SHOW COMPENSATION PAGE
    // ==============================
    @GetMapping("/compensation")
    public String show(@RequestParam("id") Long id, Model model) {

        List<Compensation> list = service.getCompensationByUserId(id);

        model.addAttribute("compensation", list);
        model.addAttribute("compensationDTO", new CompensationDTO());
        model.addAttribute("userId", id);

        return "compensationView";
    }

    // ==============================
    // ADD COMPENSATION
    // ==============================
    @PostMapping("/compensation/add")
    public String addCompensation(
            @ModelAttribute("compensationDTO") CompensationDTO dto) {

        service.addCompensation(dto);

        return "redirect:/compensation?id=" + dto.getUserId();
    }

    // ==============================
    // EDIT COMPENSATION
    // ==============================
    @GetMapping("/compensation/edit/{id}")
    public String editCompensation(@PathVariable Long id, Model model) {

        Compensation comp = service.getById(id);

        Long userId = comp.getUser().getId();

        model.addAttribute("editComp", comp);
        model.addAttribute("editMode", true);
        model.addAttribute("userId", userId);
        model.addAttribute("compensation",
                service.getCompensationByUserId(userId));
        model.addAttribute("compensationDTO", new CompensationDTO());

        return "compensationView";
    }

    // ==============================
    // UPDATE COMPENSATION
    // ==============================
    @PostMapping("/compensation/update")
    public String updateCompensation(
            @RequestParam("id") Long id,
            @RequestParam("amount") Double amount,
            @RequestParam("description") String description) {

        Compensation comp = service.getById(id);

        // As per Story 1.8:
        // Only amount and description can be edited
        comp.setAmount(amount);
        comp.setDescription(description);

        service.save(comp);

        return "redirect:/compensation?id=" + comp.getUser().getId();
    }

}
