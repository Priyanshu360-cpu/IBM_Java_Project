package com.ibm.casestudy.dto;


import java.time.YearMonth;

public class MonthlyCompensationDTO {

    public Long getUserId() {
		return userId;
	}

	public void setUserId(Long userId) {
		this.userId = userId;
	}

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

	public YearMonth getMonth() {
		return month;
	}

	public void setMonth(YearMonth month) {
		this.month = month;
	}

	public Double getTotalAmount() {
		return totalAmount;
	}

	public void setTotalAmount(Double totalAmount) {
		this.totalAmount = totalAmount;
	}

	private Long userId;
    private String firstName;
    private String lastName;
    private YearMonth month;
    private Double totalAmount;

    public MonthlyCompensationDTO(Long userId,
                                   String firstName,
                                   String lastName,
                                   YearMonth month,
                                   Double totalAmount) {
        this.userId = userId;
        this.firstName = firstName;
        this.lastName = lastName;
        this.month = month;
        this.totalAmount = totalAmount;
    }

    
}
