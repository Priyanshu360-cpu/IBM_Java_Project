package com.ibm.casestudy.repository;

import com.ibm.casestudy.model.User;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserRepository extends JpaRepository<User, Long> {
}
