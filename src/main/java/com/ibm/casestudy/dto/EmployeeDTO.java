package com.ibm.casestudy.dto;

import java.util.Date;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.PastOrPresent;
import javax.validation.constraints.Pattern;
import javax.validation.constraints.Size;

import org.springframework.format.annotation.DateTimeFormat;

public class EmployeeDTO {
	private Long id;
	
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}


    @NotBlank(message="First Name cant be empty")
    @Size(min = 2, max = 50, message = "First Name must be 2-50 characters")
    @Pattern(regexp = "^[A-Za-z]+$", message = "First Name must contain only letters")
    private String firstName;
    
    @NotBlank(message="Last Name cant be empty")
    @Size(min = 2, max = 50, message = "Last Name must be 2-50 characters")
    @Pattern(regexp = "^[A-Za-z]+$", message = "Last Name must contain only letters")
    private String lastName;
    

    @Size(max = 50, message = "Middle Name must not exceed 50 characters")
    @Pattern(regexp = "^[A-Za-z]*$", message = "Middle Name must contain only letters")
    private String middleName;

    
    @NotNull(message="Date of Birth cant be empty")
    @PastOrPresent(message="Date of Birth cannot be in the future")
    @DateTimeFormat(pattern = "yyyy-MM-dd")  
    private Date birthDate;
    
    @NotBlank(message="Position cant be empty")
    private String position;
    
    public String getFirstName() {
		return firstName;
	}

	public void setFirstName(String firstName) {
		this.firstName = firstName;
	}

	public String getLastName() {
		return lastName;
	}

	public String getPosition() {
		return position;
	}

	public void setPosition(String position) {
		this.position = position;
	}

	public void setLastName(String lastName) {
		this.lastName = lastName;
	}

	public String getMiddleName() {
		return middleName;
	}

	public void setMiddleName(String middleName) {
		this.middleName = middleName;
	}

	public Date getBirthDate() {
		return birthDate;
	}

	public void setBirthDate(Date birthDate) {
		this.birthDate = birthDate;
	}

}
