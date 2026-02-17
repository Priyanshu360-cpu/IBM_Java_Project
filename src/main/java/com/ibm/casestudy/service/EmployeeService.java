package com.ibm.casestudy.service;

import com.ibm.casestudy.dto.SearchDto;
import com.ibm.casestudy.dto.EmployeeDTO;
import com.ibm.casestudy.exception.DuplicateEmployeeException;
import com.ibm.casestudy.model.Employee;
import com.ibm.casestudy.repository.EmployeeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class EmployeeService {

	@Autowired
	private EmployeeRepository repo;

	public void addUser(EmployeeDTO dto) {

	    String middleName = dto.getMiddleName();

	    if (middleName != null && middleName.trim().isEmpty()) {
	        middleName = null;
	    }

	    boolean exists = repo
	            .findByFirstNameIgnoreCaseAndMiddleNameIgnoreCaseAndLastNameIgnoreCaseAndBirthDate(
	                    dto.getFirstName().trim(),
	                    middleName,
	                    dto.getLastName().trim(),
	                    dto.getBirthDate())
	            .isPresent();

	    if (exists) {
	        throw new DuplicateEmployeeException(
	                "Employee already exists with same name and birth date");
	    }

	    Employee user = new Employee();
	    user.setFirstName(dto.getFirstName().trim());
	    user.setMiddleName(middleName);
	    user.setLastName(dto.getLastName().trim());
	    user.setBirthDate(dto.getBirthDate());
	    user.setPosition(dto.getPosition());

	    repo.save(user);
	}

	

	public List<Employee> getAllUsers() {
		return repo.findAll();
	}
	public Optional<Employee> getUserbyID(Long id) {
		return repo.findById(id);
	}

	public void editUser(Long id, EmployeeDTO dto) {

	    Employee existingUser = repo.findById(id)
	            .orElseThrow(() -> new RuntimeException("User not found"));

	    String firstName = dto.getFirstName().trim();
	    String lastName = dto.getLastName().trim();
	    String middleName = dto.getMiddleName();
	    
	    if (middleName != null) {
	        middleName = middleName.trim();
	        if (middleName.isEmpty()) {
	            middleName = null;
	        }
	    }

	    Optional<Employee> duplicateUser = repo
	            .findByFirstNameIgnoreCaseAndMiddleNameIgnoreCaseAndLastNameIgnoreCaseAndBirthDate(
	                    firstName,
	                    middleName,
	                    lastName,
	                    dto.getBirthDate());

	    if (duplicateUser.isPresent() && 
	        !duplicateUser.get().getId().equals(id)) {

	        throw new DuplicateEmployeeException(
	                "Another employee already exists with same name and birth date");
	    }

	    existingUser.setFirstName(firstName);
	    existingUser.setMiddleName(middleName);
	    existingUser.setLastName(lastName);
	    existingUser.setBirthDate(dto.getBirthDate());
	    existingUser.setPosition(dto.getPosition());

	    repo.save(existingUser);
	}


	public List<Employee> searchEmployee(SearchDto searchDto) {
		String firstName = searchDto.getFirstName();
		String lastName = searchDto.getLastName();
		String position = searchDto.getPosition();
		List<Employee> users = repo.search(firstName, lastName, position);
		return users;
	}
	
	public List<Employee> searchEmployee(String firstName, String lastName, String position) {

		List<Employee> users = repo.search(firstName, lastName, position);
		return users;
	}
}
