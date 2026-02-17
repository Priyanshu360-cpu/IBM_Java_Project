package com.ibm.casestudy.validation;


import javax.validation.Constraint;
import javax.validation.Payload;
import java.lang.annotation.*;

@Documented
@Constraint(validatedBy = DescriptionValidator.class)
@Target({ ElementType.TYPE })
@Retention(RetentionPolicy.RUNTIME)
public @interface ValidDescription {
    String message() default "Description is required for this type";
    Class<?>[] groups() default {};
    Class<? extends Payload>[] payload() default {};
}
