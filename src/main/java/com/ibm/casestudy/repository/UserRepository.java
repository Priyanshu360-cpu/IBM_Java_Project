package com.ibm.casestudy.repository;

import java.util.Date;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.ibm.casestudy.model.User;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {

    @Query("SELECT u FROM User u WHERE (COALESCE(:firstName, '') = '' OR LOWER(u.firstName) LIKE LOWER(CONCAT('%', :firstName, '%'))) AND (COALESCE(:lastName,  '') = '' OR LOWER(u.lastName)  LIKE LOWER(CONCAT('%', :lastName,  '%'))) AND (:position IS NULL OR u.position = :position)")
    List<User> search(
        @Param("firstName") String firstName,
        @Param("lastName")  String lastName,
        @Param("position") String position
    );
    Optional<User> findByFirstNameIgnoreCaseAndMiddleNameIgnoreCaseAndLastNameIgnoreCaseAndBirthDate(
            String firstName,
            String middleName,
            String lastName,
            Date birthDate
    );
    
}
