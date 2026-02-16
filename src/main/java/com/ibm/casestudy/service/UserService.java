package com.ibm.casestudy.service;

import com.ibm.casestudy.dto.SearchDto;
import com.ibm.casestudy.dto.UserDTO;
import com.ibm.casestudy.model.User;
import com.ibm.casestudy.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class UserService {

	@Autowired
	private UserRepository repo;

	public void addUser(UserDTO dto) {
		User user = new User();
		user.setFirstName(dto.getFirstName());
		user.setLastName(dto.getLastName());
		user.setMiddleName(dto.getMiddleName());
		user.setBirthDate(dto.getBirthDate());
		user.setPosition(dto.getPosition());
		repo.save(user);
	}
	

	public List<User> getAllUsers() {
		return repo.findAll();
	}
	public Optional<User> getUserbyID(Long id) {
		return repo.findById(id);
	}

	public void editUser(Long id,UserDTO user) {
		User optionalUser = repo.findById(id).orElseThrow(()->new RuntimeException("User not found"));
		optionalUser.setFirstName(user.getFirstName());
		optionalUser.setLastName(user.getLastName());
		optionalUser.setMiddleName(user.getMiddleName());
		optionalUser.setBirthDate(user.getBirthDate());
		optionalUser.setPosition(user.getPosition());
		repo.save(optionalUser);
		
	}

	public List<User> searchEmployee(SearchDto searchDto) {
		String firstName = searchDto.getFirstName();
		String lastName = searchDto.getLastName();
		String position = searchDto.getPosition();
		List<User> users = repo.search(firstName, lastName, position);
		return users;
	}
	
	public List<User> searchEmployee(String firstName, String lastName, String position) {

		List<User> users = repo.search(firstName, lastName, position);
		return users;
	}
}
