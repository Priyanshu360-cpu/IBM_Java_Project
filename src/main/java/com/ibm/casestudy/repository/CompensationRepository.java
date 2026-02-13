package com.ibm.casestudy.repository;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;

import com.ibm.casestudy.model.Compensation;

public interface CompensationRepository  extends JpaRepository<Compensation, Long>,JpaSpecificationExecutor<Compensation> {
    List<Compensation> findByUserId(Long userId);
    Page<Compensation> findAll(Pageable pageable);

}
