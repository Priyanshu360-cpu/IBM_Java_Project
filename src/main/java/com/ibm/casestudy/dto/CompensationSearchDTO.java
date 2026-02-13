package com.ibm.casestudy.dto;

public class CompensationSearchDTO {
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	private Long id;
	
	public CompensationSearchDTO(Long id) {
		super();
		this.id=id;
		
		
	}
}
	