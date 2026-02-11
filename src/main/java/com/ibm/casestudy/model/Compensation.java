package com.ibm.casestudy.model;

import java.time.YearMonth;
import javax.persistence.*;

import com.ibm.casestudy.resources.Type;


@Entity
@Table(name = "compensation")
public class Compensation {
	
	  @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    private Long compensationId;
	  
	  @Column(nullable = false)
	    private Double amount;
	  
	  @Column(nullable = true)
	    private String description;
	  
	  @Column(nullable = false)
	    private Type type;
	  
	  public Type getType() {
		return type;
	}

	  public void setType(Type type) {
		  this.type = type;
	  }

	  @Column(nullable = false)
	    private YearMonth date;
	  
	  @Column(nullable = false)
	   private Long uid;
	  
	  public Long getCompensationId() {
		return compensationId;
	}

	public void setCompensationId(Long compensationId) {
		this.compensationId = compensationId;
	}

	public Double getAmount() {
		return amount;
	}

	public void setAmount(Double amount) {
		this.amount = amount;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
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


	  
}
