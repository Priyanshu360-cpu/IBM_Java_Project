package com.ibm.casestudy.dto;


import java.time.YearMonth;

import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

import org.springframework.format.annotation.DateTimeFormat;

import com.ibm.casestudy.resources.Type;

public class CompensationDTO {
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	private Long id; 
	@NotNull(message = "Amount cant be null")
    private Double amount;
	
	@Enumerated(EnumType.STRING)
	@NotNull(message="Types need to be provided")
	private Type type;

    
	@NotNull(message = "Date is required")
	@DateTimeFormat(pattern = "yyyy-MM")
	private YearMonth date;
    
    public Long getUserId() {
		return userId;
	}

	public void setUserId(Long userId) {
		this.userId = userId;
	}

	@NotNull(message = "you need to select a valid employee to add compensation")
    private Long userId;

	@NotBlank(message="description cant be blank")
    @Size(min = 0, max = 500, message = "Description shouldn't exceed 500 characters")
    private String description;
    


	public Double getAmount() {
		return amount;
	}

	public void setAmount(Double amount) {
		this.amount = amount;
	}

	public Type getType() {
		return type;
	}

	public void setType(Type type) {
		this.type = type;
	}

	public YearMonth getDate() {
		return date;
	}

	public void setDate(YearMonth date) {
		this.date = date;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

    
}
