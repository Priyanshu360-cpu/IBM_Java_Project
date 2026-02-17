package com.ibm.casestudy.validation;

import javax.validation.ConstraintValidator;
import javax.validation.ConstraintValidatorContext;

import com.ibm.casestudy.dto.CompensationDTO;
import com.ibm.casestudy.resources.Type;

public class DescriptionValidator
        implements ConstraintValidator<ValidDescription, CompensationDTO> {

    @Override
    public boolean isValid(CompensationDTO dto, ConstraintValidatorContext context) {

        if (dto == null) {
            return true;
        }

        if (dto.getType() != null && dto.getType() != Type.SALARY) {

            if (dto.getDescription() == null || dto.getDescription().trim().isEmpty()) {

                context.disableDefaultConstraintViolation();
                context.buildConstraintViolationWithTemplate(
                        "Description is required for this type")
                        .addPropertyNode("description")   
                        .addConstraintViolation();

                return false;
            }
        }

        return true;
    }
}
