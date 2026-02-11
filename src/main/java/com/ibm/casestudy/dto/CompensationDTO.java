package com.ibm.casestudy.dto;


import java.time.YearMonth;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;

import org.springframework.format.annotation.DateTimeFormat;

import com.ibm.casestudy.resources.Type;

public class CompensationDTO {

	@NotBlank(message = "Amount cant be null")
    private Double amount;
	
	@NotBlank(message="Types need to be provided")
	private Type type;
    
	@NotNull(message = "Date is required")
	@DateTimeFormat(pattern = "yyyy-MM")
	private YearMonth date;
    
    @NotBlank(message = "you need to select a valid employee to add compensation")
    private Long uid;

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

	public Long getUid() {
		return uid;
	}

	public void setUid(Long uid) {
		this.uid = uid;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

    
}
