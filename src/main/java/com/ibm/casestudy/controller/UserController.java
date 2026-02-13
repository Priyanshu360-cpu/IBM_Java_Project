package com.ibm.casestudy.controller;

import java.util.List;

import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ibm.casestudy.dto.SearchDto;
import com.ibm.casestudy.dto.UserDTO;
import com.ibm.casestudy.model.User;
import com.ibm.casestudy.service.UserService;

@Controller
public class UserController {

	@Autowired
	private UserService service;

	@GetMapping("/users")
	public String showUsers(Model model) {
		List<User> users = service.getAllUsers();
		model.addAttribute("users", users);
		model.addAttribute("userDTO", new UserDTO());
		return "userform";
	}

	@PostMapping("user/add")
	public String addUser(@Valid @ModelAttribute("userDTO") UserDTO userDTO, BindingResult result, Model model) {
		if (result.hasErrors()) {
			model.addAttribute("users", service.getAllUsers());
			return "userform";
		}
		service.addUser(userDTO);
		return "redirect:/user";
	}

	@GetMapping("/user")
	public String userPage(Model model) {
		model.addAttribute("userDTO", new UserDTO()); // for form
		model.addAttribute("users", service.getAllUsers()); // to list users
		return "userform";
	}

	

	@GetMapping("/search")
	public String search(@RequestParam(value = "firstName", required = false) String firstName,
			@RequestParam(value = "lastName", required = false) String lastName,
			@RequestParam(value = "position", required = false) String position, Model model) {
		// Normalize empty strings (optional but helps avoid strict equals on empty)

		SearchDto searchDto = new SearchDto(firstName, lastName, position);
		normalize(searchDto);

		// Call service (should handle null/empty internally or as shown here)
		List<User> users = service.searchEmployee(searchDto);

		model.addAttribute("users", users);
		return "search"; // resolves to search.jsp
	}

	private void normalize(SearchDto dto) {
		dto.setFirstName(emptyToNull(dto.getFirstName()));
		dto.setLastName(emptyToNull(dto.getLastName()));
		dto.setPosition(emptyToNull(dto.getPosition()));
	}

	private String emptyToNull(String s) {
		return (s == null || s.trim().isEmpty()) ? null : s.trim();
	}

	@GetMapping("/user/employees")
	public List<User> getUsers(@ModelAttribute SearchDto searchDto) {
		return service.searchEmployee(searchDto);
	}


    // Populate form for editing existing user
    @GetMapping("/edit/{id}")
    public String editUser(@PathVariable Long id, Model model) {
        UserDTO userDTO = service.getUserById(id); // DTO for form
        model.addAttribute("userDTO", userDTO);
        model.addAttribute("users", service.getAllUsers()); // list still visible
        return "userform";
    }

    // Add or Update user (single URL)
    @PostMapping("/saveOrUpdate")
    public String saveOrUpdate(@Valid @ModelAttribute("userDTO") UserDTO userDTO,
                               BindingResult result, Model model) {
        if(result.hasErrors()) {
            model.addAttribute("users", service.getAllUsers());
            return "userform"; // show errors
        }

        if(userDTO.getId() == null) {
            service.addUser(userDTO); // new user
        } else {
            service.updateUser(userDTO); // existing user
        }

        return "redirect:/user/list";
    }
}
