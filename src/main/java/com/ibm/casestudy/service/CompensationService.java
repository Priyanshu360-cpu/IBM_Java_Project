package com.ibm.casestudy.service;

import com.ibm.casestudy.dto.CompensationDTO;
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

    @Autowired
    private UserRepository userRepository;

    // ==============================
    // ADD COMPENSATION (Story 1.5)
    // ==============================
    public void addCompensation(CompensationDTO dto) {

        User user = userRepository.findById(dto.getUserId())
                .orElseThrow(() -> new RuntimeException("User not found"));

        validateCompensation(dto);

        Compensation compensation = new Compensation();
        compensation.setAmount(dto.getAmount());
        compensation.setType(dto.getType());
        compensation.setDescription(dto.getDescription());
        compensation.setDate(dto.getDate());
        compensation.setUser(user);

        repo.save(compensation);
    }

    // ==============================
    // GET ALL
    // ==============================
    public List<Compensation> getAllCompensation() {
        return repo.findAll();
    }

    // ==============================
    // GET BY USER ID
    // ==============================
    public List<Compensation> getCompensationByUserId(Long userId) {
        return repo.findByUserId(userId);
    }

    // ==============================
    // GET BY COMPENSATION ID
    // ==============================
    public Compensation getById(Long id) {
        return repo.findById(id)
                .orElseThrow(() -> new RuntimeException("Compensation not found"));
    }

    // ==============================
    // UPDATE (Story 1.8)
    // ==============================
    public void updateCompensation(Long id, Double amount, String description) {

        Compensation comp = getById(id);

        // Only amount and description editable
        comp.setAmount(amount);
        comp.setDescription(description);

        // Validate again before saving
        validateEdit(comp);

        repo.save(comp);
    }

    // ==============================
    // SAVE (Reusable)
    // ==============================
    public void save(Compensation compensation) {
        repo.save(compensation);
    }

    // ==============================
    // VALIDATION (Story 1.5 Rules)
    // ==============================
    private void validateCompensation(CompensationDTO dto) {

        if (dto.getAmount() == null) {
            throw new RuntimeException("Amount is required");
        }

        switch (dto.getType()) {

            case SALARY:
                // Only one salary per month per user
                boolean exists = repo.existsByUserIdAndTypeAndDate(
                        dto.getUserId(),
                        dto.getType(),
                        dto.getDate());

                if (exists) {
                    throw new RuntimeException("Salary already exists for this month");
                }
                break;

            case BONUS:
            case COMMISSION:
            case ALLOWANCE:
                if (dto.getAmount() <= 0) {
                    throw new RuntimeException("Amount must be greater than zero");
                }
                if (dto.getDescription() == null || dto.getDescription().isEmpty()) {
                    throw new RuntimeException("Description is required");
                }
                break;

            case ADJUSTMENT:
                if (dto.getAmount() == 0) {
                    throw new RuntimeException("Adjustment amount cannot be zero");
                }
                if (dto.getDescription() == null || dto.getDescription().isEmpty()) {
                    throw new RuntimeException("Description is required");
                }
                break;
        }
    }

    // ==============================
    // VALIDATION FOR EDIT (Story 1.8)
    // ==============================
    private void validateEdit(Compensation comp) {

        switch (comp.getType()) {

            case BONUS:
            case COMMISSION:
            case ALLOWANCE:
                if (comp.getAmount() <= 0) {
                    throw new RuntimeException("Amount must be greater than zero");
                }
                break;

            case ADJUSTMENT:
                if (comp.getAmount() == 0) {
                    throw new RuntimeException("Adjustment cannot be zero");
                }
                break;

            default:
                break;
        }

        if (comp.getDescription() == null || comp.getDescription().isEmpty()) {
            throw new RuntimeException("Description is required");
        }
    }
}
