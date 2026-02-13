package com.ibm.casestudy.repository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.ibm.casestudy.model.Compensation;
import com.ibm.casestudy.resources.Type;

public interface CompensationRepository  extends JpaRepository<Compensation, Long> {
	boolean existsByUserIdAndTypeAndDate(Long userId,
            Type type,
            LocalDate date);

    List<Compensation> findByUserId(Long userId);
}
