package com.ibm.casestudy.service;


import com.ibm.casestudy.dto.CompensationDTO;
import com.ibm.casestudy.dto.UserDTO;
import com.ibm.casestudy.model.Compensation;
import com.ibm.casestudy.model.User;
import com.ibm.casestudy.repository.CompensationRepository;
import com.ibm.casestudy.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CompensationService {

    @Autowired
    private CompensationRepository repo;

    public void addUser(CompensationDTO dto) {
        Compensation compensation = new Compensation();
        
        compensation.setAmount(dto.getAmount());
        compensation.setType(dto.getType());
        compensation.setDescription(dto.getDescription());
        compensation.setDate(dto.getDate());
        compensation.setUid(dto.getUid());
        
        repo.save(compensation);
    }

    public List<Compensation> getAllCompensation() {
        return repo.findAll();
    }
}
