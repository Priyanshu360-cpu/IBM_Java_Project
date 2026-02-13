package com.ibm.casestudy.repository;

import java.time.LocalDate;
import java.time.YearMonth;
import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.ibm.casestudy.dto.MonthlyCompensationDTO;
import com.ibm.casestudy.model.Compensation;

public interface CompensationRepository  extends JpaRepository<Compensation, Long>,JpaSpecificationExecutor<Compensation> {
    List<Compensation> findByUserId(Long userId);
    Page<Compensation> findAll(Pageable pageable);
    @Query("SELECT new com.ibm.casestudy.dto.MonthlyCompensationDTO(" +
    	       "c.user.id, c.user.firstName, c.user.lastName, c.date, SUM(c.amount)) " +
    	       "FROM Compensation c " +
    	       "WHERE (:userId IS NULL OR c.user.id = :userId) " +
    	       "AND (:startDate IS NULL OR c.date >= :startDate) " +
    	       "AND (:endDate IS NULL OR c.date <= :endDate) " +
    	       "GROUP BY c.user.id, c.user.firstName, c.user.lastName, c.date")
    	Page<MonthlyCompensationDTO> findMonthlySummary(
    	        @Param("userId") Long userId,
    	        @Param("startDate") YearMonth startDate,
    	        @Param("endDate") YearMonth endDate,
    	        Pageable pageable
    	);
	List<Compensation> findByUserIdAndDate(Long userId, YearMonth ym);
	@Query("SELECT c FROM Compensation c WHERE c.user.id = :userId AND c.date >= :start AND c.date <= :end ORDER BY c.date ASC")
    List<Compensation> findByUserAndMonth(@Param("userId") Long userId,
                                              @Param("start") LocalDate start,
                                              @Param("end") LocalDate end);



}
