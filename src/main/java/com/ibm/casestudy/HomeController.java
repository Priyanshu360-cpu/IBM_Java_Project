package com.ibm.casestudy;

import com.ibm.casestudy.model.User;
import com.ibm.casestudy.service.UserService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class HomeController {

    private final UserService userService;

    public HomeController(UserService userService) {
        this.userService = userService;
    }

    // show page + list users
    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("users", userService.findAll());
        return "home";
    }

    // insert user
    @PostMapping("/add")
    public String addUser(@RequestParam String name,
                          @RequestParam String email) {

        User u = new User();
        u.setName(name);
        u.setEmail(email);

        userService.save(u);
        return "redirect:/";
    }
}
