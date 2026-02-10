package com.ibm.casestudy.service;

import com.ibm.casestudy.dto.UserDTO;
import com.ibm.casestudy.model.User;
import com.ibm.casestudy.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserService {

    @Autowired
    private UserRepository repo;

    public void addUser(UserDTO dto) {
        User user = new User();
        user.setFirstName(dto.getFirstName());
        user.setLastName(dto.getLastName());
        user.setMiddleName(dto.getMiddleName());
        user.setBirthDate(dto.getBirthDate()); 
        repo.save(user);
    }

    public List<User> getAllUsers() {
        return repo.findAll();
    }
}
