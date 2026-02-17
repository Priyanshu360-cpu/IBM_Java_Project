package com.ibm.casestudy.service;


import com.ibm.casestudy.dto.CompensationDTO;
import com.ibm.casestudy.dto.CompensationSearchDTO;
import com.ibm.casestudy.dto.UserDTO;
import com.ibm.casestudy.model.Compensation;
import com.ibm.casestudy.model.User;
import com.ibm.casestudy.repository.CompensationRepository;
import com.ibm.casestudy.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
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
    private UserRepository employeeRepository;

    public void addCompensation(CompensationDTO dto) {

        User user = employeeRepository.findById(dto.getUserId())
                .orElseThrow(() -> new RuntimeException("Employee not found"));

        Compensation compensation = new Compensation();
        compensation.setAmount(dto.getAmount());
        compensation.setType(dto.getType());
        compensation.setDescription(dto.getDescription());
        compensation.setDate(dto.getDate());
        compensation.setUser(user);   

        repo.save(compensation);
    };
    
    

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
    
    public void EditCompensation(Long id,CompensationDTO compensationDTO) {
    	Compensation compensation=repo.findById(id).orElseThrow(()->new RuntimeException("User not found"));
    	compensation.setAmount(compensationDTO.getAmount());
    	compensation.setDate(compensationDTO.getDate());
    	compensation.setDescription(compensationDTO.getDescription());
    	compensation.setType(compensationDTO.getType());
    	repo.save(compensation);
    }
}
