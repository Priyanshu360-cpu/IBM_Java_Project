package com.ibm.casestudy.controller;

import java.util.List;
import java.util.Optional;

import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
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
		model.addAttribute("userDTO", new UserDTO());
		model.addAttribute("users", service.getAllUsers());
		return "userform";
	}

	@GetMapping("/search")
	public String search(@RequestParam(value = "firstName", required = false) String firstName,
			@RequestParam(value = "lastName", required = false) String lastName,
			@RequestParam(value = "position", required = false) String position, Model model) {

		SearchDto searchDto = new SearchDto(firstName, lastName, position);
		normalize(searchDto);

		List<User> users = service.searchEmployee(searchDto);

		model.addAttribute("users", users);
		return "search";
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
	@PostMapping("/user/edit")
	public String editEmployee(
	        @ModelAttribute("userDTO") UserDTO userDTO,
	        @RequestParam("id") Long id) {

	    service.editUser(id, userDTO);
	    return "/home";
	}

	@GetMapping("/edit-employee")
	public String editScreen(@Valid @ModelAttribute("userDTO") UserDTO userDTO, BindingResult result,@RequestParam(value = "id", required = true) Long id, Model model) {
		Optional<User> user = service.getUserbyID(id);
		System.out.println(user);
		if (user == null)
			return "userForm";

		else {
			model.addAttribute("user", user.get());
			model.addAttribute("id",id);
			return "editPage";
		}
	}
}
