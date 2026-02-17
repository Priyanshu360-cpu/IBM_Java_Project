package com.ibm.casestudy.config;

import javax.validation.Validator;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.web.config.EnableSpringDataWebSupport;
import org.springframework.validation.beanvalidation.LocalValidatorFactoryBean;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

@Configuration
@EnableWebMvc
@EnableSpringDataWebSupport   
@ComponentScan(basePackages = "com.ibm.casestudy")
public class WebMvcConfig implements org.springframework.web.servlet.config.annotation.WebMvcConfigurer  {
	
	@Bean
    public LocalValidatorFactoryBean validator() {
        return new LocalValidatorFactoryBean();
    }
    @Bean
    public InternalResourceViewResolver viewResolver() {
        InternalResourceViewResolver vr =
                new InternalResourceViewResolver();
        vr.setPrefix("/WEB-INF/vistas/");
        vr.setSuffix(".jsp");
        return vr;
    }

    @Override
    public org.springframework.validation.Validator getValidator() {
        return validator();
    }
  
}

