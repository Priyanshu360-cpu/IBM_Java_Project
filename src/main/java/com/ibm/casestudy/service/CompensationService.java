package com.ibm.casestudy.service;


import com.ibm.casestudy.dto.CompensationDTO;
import com.ibm.casestudy.exception.DuplicateSalaryException;
import com.ibm.casestudy.model.Compensation;
import com.ibm.casestudy.model.Employee;
import com.ibm.casestudy.repository.CompensationRepository;
import com.ibm.casestudy.repository.EmployeeRepository;
import com.ibm.casestudy.resources.Type;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.YearMonth;
import java.util.Collections;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class CompensationService {

    @Autowired
    private CompensationRepository repo;

    
    @Autowired
    private EmployeeRepository employeeRepository;

    public void addCompensation(CompensationDTO dto) {

        Employee user = employeeRepository.findById(dto.getUserId())
                .orElseThrow(() -> new RuntimeException("Employee not found"));

        if (dto.getType() == Type.SALARY) {

            boolean salaryExists = repo
                    .findByUserIdAndTypeAndDate(
                            dto.getUserId(),
                            Type.SALARY,
                            dto.getDate())
                    .isPresent();

            if (salaryExists) {
                throw new DuplicateSalaryException(
                        "Salary already exists for this employee for this month");
            }
        }

        Compensation compensation = new Compensation();
        compensation.setAmount(dto.getAmount());
        compensation.setType(dto.getType());
        compensation.setDescription(dto.getDescription());
        compensation.setDate(dto.getDate());
        compensation.setUser(user);

        repo.save(compensation);
    }

    
    

    public List<Compensation> getAllCompensation() {
        return repo.findAll();
    }
    
    public List<Compensation> getCompensationByUserId(Long userId) {
        return repo.findByUserId(userId);
    }
 
    public Optional<Compensation> getCompensationById(Long compensationId){
    	return repo.findById(compensationId);
    }


    public List<Compensation> findByUserAndMonth(Long userId, YearMonth month) {
        if (userId == null || month == null) {
            return Collections.emptyList();
        }

        List<Compensation> allUserCompensations = repo.findByUserId(userId);

        return allUserCompensations.stream()
                .filter(c -> month.equals(c.getDate()))
                .collect(Collectors.toList());
    }
    
    public void EditCompensation(Long id, CompensationDTO dto) {
        Compensation compensation = repo.findById(id)
                .orElseThrow(() -> new RuntimeException("Compensation not found"));

        if (dto.getType() == Type.SALARY) {
            boolean salaryExists = repo.findByUserIdAndTypeAndDate(dto.getUserId(), Type.SALARY, dto.getDate())
                    .filter(c -> !c.getCompensationId().equals(id)) 
                    .isPresent();

            if (salaryExists) {
                throw new DuplicateSalaryException(
                        "Salary already exists for this employee for this month");
            }
        }

        compensation.setAmount(dto.getAmount());
        compensation.setDate(dto.getDate());
        compensation.setDescription(dto.getDescription());
        compensation.setType(dto.getType());
        compensation.setUser(employeeRepository.findById(dto.getUserId())
                .orElseThrow(() -> new RuntimeException("Employee not found")));

        repo.save(compensation);
    }

}
