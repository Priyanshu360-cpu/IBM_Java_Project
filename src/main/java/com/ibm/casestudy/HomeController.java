package com.ibm.casestudy;

import com.ibm.casestudy.dto.UserDTO;
import com.ibm.casestudy.model.User;
import com.ibm.casestudy.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import javax.validation.Valid;
import java.util.List;

@Controller
public class HomeController {

    @Autowired
    private UserService service;

    @GetMapping("/")
    public String showUsers(Model model) {
        List<User> users = service.getAllUsers();
        model.addAttribute("users", users);
        model.addAttribute("userDTO", new UserDTO());
        return "home";
    }

    @PostMapping("/add")
    public String addUser(@Valid @ModelAttribute("userDTO") UserDTO userDTO,
                          BindingResult result,
                          Model model) {
        if (result.hasErrors()) {
            model.addAttribute("users", service.getAllUsers());
            return "home";
        }
        service.addUser(userDTO);
        return "redirect:/";
    }
}

