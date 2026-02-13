package com.ibm.casestudy.specification;

import com.ibm.casestudy.model.Compensation;
import org.springframework.data.jpa.domain.Specification;

import javax.persistence.criteria.*;
import java.time.YearMonth;

public class CompensationSpecification {

	public static Specification<Compensation> filter(
	        Long userId,
	        YearMonth singleDate,
	        YearMonth startDate,
	        YearMonth endDate,
	        Double minAmount,
	        Double maxAmount,
	        String description,
	        String type
	) {

	    return (Root<Compensation> root,
	            CriteriaQuery<?> query,
	            CriteriaBuilder cb) -> {

	        if (Compensation.class.equals(query.getResultType())) {
	            root.fetch("user", JoinType.LEFT);
	            query.distinct(true);
	        }

	        Predicate predicate = cb.conjunction();

	        if (userId != null) {
	            predicate = cb.and(predicate,
	                    cb.equal(root.get("user").get("id"), userId));
	        }

	        // ✅ Single Month
	        if (singleDate != null) {
	            predicate = cb.and(predicate,
	                    cb.equal(root.get("date"), singleDate));
	        }

	        // ✅ Month Range
	        if (startDate != null && endDate != null) {
	            predicate = cb.and(predicate,
	                    cb.between(root.get("date"),
	                            startDate,
	                            endDate));
	        }

	        if (minAmount != null) {
	            predicate = cb.and(predicate,
	                    cb.greaterThanOrEqualTo(root.get("amount"), minAmount));
	        }

	        if (maxAmount != null) {
	            predicate = cb.and(predicate,
	                    cb.lessThanOrEqualTo(root.get("amount"), maxAmount));
	        }

	        if (description != null && !description.isEmpty()) {
	            predicate = cb.and(predicate,
	                    cb.like(cb.lower(root.get("description")),
	                            "%" + description.toLowerCase() + "%"));
	        }

	        if (type != null && !type.isEmpty()) {
	            predicate = cb.and(predicate,
	                    cb.equal(root.get("type"), type));
	        }

	        return predicate;
	    };
	
    }
}
