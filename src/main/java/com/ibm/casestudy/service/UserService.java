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
        user.setName(dto.getName());
        user.setEmail(dto.getEmail());
        repo.save(user);
    }

    public List<User> getAllUsers() {
        return repo.findAll();
    }
}
