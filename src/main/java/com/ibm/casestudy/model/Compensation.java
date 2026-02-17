package com.ibm.casestudy.model;

import java.time.YearMonth;
import javax.persistence.*;
import javax.validation.constraints.NotNull;

import com.ibm.casestudy.resources.Type;

@Entity
@Table(name = "compensation")
public class Compensation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long compensationId;

    @Column(nullable = false)
    private Double amount;

    @NotNull(message="description cant be empty")
    @Column(nullable = true)
    private String description;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Type type;

    @Column(nullable = false)
    private YearMonth date;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private Employee user;

    // Getters and Setters

    public Long getCompensationId() { return compensationId; }
    public void setCompensationId(Long compensationId) { this.compensationId = compensationId; }

    public Double getAmount() { return amount; }
    public void setAmount(Double amount) { this.amount = amount; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public Type getType() { return type; }
    public void setType(Type type) { this.type = type; }

    public YearMonth getDate() { return date; }
    public void setDate(YearMonth date) { this.date = date; }

    public Employee getUser() { return user; }
    public void setUser(Employee user) { this.user = user; }
}
