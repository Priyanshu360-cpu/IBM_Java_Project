package com.ibm.casestudy.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ibm.casestudy.model.Compensation;

public interface CompensationRepository  extends JpaRepository<Compensation, Long> {
    List<Compensation> findByUserId(Long userId);
}
