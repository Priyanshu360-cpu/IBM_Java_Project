package com.ibm.casestudy.dto;

import java.util.Date;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Past;
import javax.validation.constraints.Size;

import org.springframework.format.annotation.DateTimeFormat;

public class UserDTO {


	@NotBlank(message = "Name is required")
    @Size(min = 2, max = 50, message = "First Name must be 2-50 characters")
    private String firstName;
    
    @NotBlank(message = "Name is required")
    @Size(min = 2, max = 50, message = "Last Name must be 2-50 characters")
    private String lastName;

    @Size(min = 0, max = 50, message = "Middle Name must not exceed 50 characters")
    private String middleName;
    
    @NotBlank(message="Date of Birth cant be empty")
    @Past(message = "Date of Birth must be in the past")
    @DateTimeFormat(pattern = "yyyy-MM-dd")  // <-- THIS IS IMPORTANT
    private Date birthDate;
    
    public String getFirstName() {
		return firstName;
	}

	public void setFirstName(String firstName) {
		this.firstName = firstName;
	}

	public String getLastName() {
		return lastName;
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
