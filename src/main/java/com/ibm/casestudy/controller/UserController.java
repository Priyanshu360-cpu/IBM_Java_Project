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
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ibm.casestudy.dto.SearchDto;
import com.ibm.casestudy.dto.UserDTO;
import com.ibm.casestudy.exception.DuplicateEmployeeException;
import com.ibm.casestudy.model.User;
import com.ibm.casestudy.service.UserService;

@Controller
@RequestMapping("/employee")
public class UserController {

	@Autowired
	private UserService service;

	@GetMapping("/")
	public String showUsers(Model model) {
		List<User> users = service.getAllUsers();
		model.addAttribute("users", users);
		model.addAttribute("userDTO", new UserDTO());
		return "userform";
	}

	@PostMapping("/add")
	public String addUser(@Valid @ModelAttribute("userDTO") UserDTO userDTO, BindingResult result, Model model) {
		if (result.hasErrors()) {
			model.addAttribute("users", service.getAllUsers());
			return "userform";
		}
		try {
			service.addUser(userDTO);
		} catch (DuplicateEmployeeException ex) {
			model.addAttribute("users", service.getAllUsers());
			model.addAttribute("duplicateError", ex.getMessage());
			return "userform";
		}
		return "redirect:/employee/?success=true";
	}

	@GetMapping("/employee")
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

	@GetMapping("/employees")
	public List<User> getUsers(@ModelAttribute SearchDto searchDto) {
		return service.searchEmployee(searchDto);
	}

	@PostMapping("/edit")
	public String editEmployee(@Valid @ModelAttribute("userDTO") UserDTO userDTO, BindingResult result,
			@RequestParam("id") Long id, Model model) {

		if (result.hasErrors()) {
			model.addAttribute("id", id);
			return "editPage";
		}
		try {
			service.editUser(id, userDTO);
		} catch (DuplicateEmployeeException ex) {
			model.addAttribute("users", service.getAllUsers());
			model.addAttribute("duplicateError", ex.getMessage());
			return "editPage";
		}

		return "redirect:/employee/";
	}

	@GetMapping("/edit-employee")
	public String editScreen(@RequestParam("id") Long id, Model model) {

		Optional<User> userOptional = service.getUserbyID(id);

		if (!userOptional.isPresent()) {
			return "redirect:/home";
		}

		User user = userOptional.get();

		UserDTO userDTO = new UserDTO();
		userDTO.setFirstName(user.getFirstName());
		userDTO.setMiddleName(user.getMiddleName());
		userDTO.setLastName(user.getLastName());
		userDTO.setBirthDate(user.getBirthDate());
		userDTO.setPosition(user.getPosition());

		model.addAttribute("userDTO", userDTO);
		model.addAttribute("id", id);

		return "editPage";
	}
}
