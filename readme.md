# IBM Java Case Study – Employment System

Welcome to the **Java Case Study exercise for Employment System**.

This exercise includes **eight user stories**. Before starting, review the **Architecture Overview** for the Employment System.

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Architecture Overview](#architecture-overview)
3. [Project Setup & Current Implementation](#project-setup--current-implementation)
4. [Layered Architecture & Patterns](#layered-architecture--patterns)
5. [Java Configuration vs XML](#java-configuration-vs-xml)
6. [How to Work With the Project](#how-to-work-with-the-project)
7. [DTO & Validation](#dto--validation)
8. [Running the Application](#running-the-application)
9. [Branching & Merge Workflow](#branching--merge-workflow)
10. [Next Steps / TODO](#next-steps--todo)

---

## Project Overview

**Purpose:**
This system manages employees and their compensation. It demonstrates best practices for:

* Spring MVC
* Spring Data JPA
* Hibernate ORM
* Java EE technologies (JSP, JSTL, Servlets)
* Layered architecture (Controller-Service-Repository)
* **DTOs with validation** to separate form data from entities

**Technology Stack:**

* Java 8
* Spring Framework 5.x
* Spring MVC / Spring Data JPA
* Hibernate 5.x
* Maven
* Apache Tomcat 9
* MySQL
* JSP + JSTL

---

## Architecture Overview

**Goals:**

* **Layered Architecture**: Presentation, Service, and Repository layers are independent for parallel development.
* **Low Coupling / High Cohesion**: Components are loosely coupled and highly focused.
* **Separation of Concerns**: Responsibilities are distributed across layers.

**Layers:**

1. **Controller (Presentation Layer)**
   Handles HTTP requests, prepares the model, and returns views (JSP pages).

2. **Service Layer**
   Business logic, validation, and transactions are handled here.

3. **Repository / DAO Layer**
   Communicates with the database via Spring Data JPA repositories.

4. **Model / Entity Layer**
   Represents database tables as Java classes with JPA annotations.

5. **DTO Layer (Data Transfer Objects)**
   Contains classes that represent form/request data. DTOs carry input from UI and are validated before mapping to entities.

**Example Structure:**

```
com.ibm.casestudy
│
├── controller
├── service
├── repository
├── model       # JPA entities
├── dto         # Data Transfer Objects for forms
└── config
```

---

## Project Setup & Current Implementation

### Maven Dependencies

* Spring MVC / Context / ORM
* Spring Data JPA
* Hibernate Core
* MySQL Connector
* JSP / JSTL
* JUnit 5
* Validation API (JSR-303 / Hibernate Validator)

### Spring MVC Configuration (`WebMvcConfig.java`)

* **Annotation-based configuration**

```java
@Configuration
@EnableWebMvc
@ComponentScan(basePackages = "com.ibm.controller")
public class WebMvcConfig {
    @Bean
    public InternalResourceViewResolver viewResolver() {
        InternalResourceViewResolver vr = new InternalResourceViewResolver();
        vr.setPrefix("/WEB-INF/views/");
        vr.setSuffix(".jsp");
        return vr;
    }
}
```

### JPA / Hibernate Configuration (`PersistanceConfig.java`)

* **Annotation-based, no XML required**

```java
@Configuration
@EnableTransactionManagement
@ComponentScan(basePackages = "com.ibm")
@EnableJpaRepositories(basePackages = "com.ibm.casestudy.repository")
public class PersistanceConfig {
    @Bean
    public DataSource dataSource() { ... }

    @Bean
    public LocalContainerEntityManagerFactoryBean entityManagerFactory() { ... }

    @Bean
    public PlatformTransactionManager transactionManager(EntityManagerFactory emf) {
        return new JpaTransactionManager(emf);
    }

    @Bean
    public PersistenceExceptionTranslationPostProcessor exceptionTranslation() {
        return new PersistenceExceptionTranslationPostProcessor();
    }
}
```

---

## Layered Architecture & Patterns

**Patterns used:**

* **Repository Pattern**: Interface-based data access using Spring Data JPA.
  Example: `EmployeeRepository extends JpaRepository<Employee, Long>`

* **Service Pattern**: Encapsulates business logic.
  Example: `EmployeeService` with `addEmployee(UserDTO dto)`

* **Controller Pattern**: Handles HTTP requests, validates input using DTO, and returns model + view.
  Example: `EmployeeController` with `@GetMapping` and `@PostMapping` using `@Valid UserDTO`

**Advantages:**

* Clear separation of concerns
* Easier testing (unit & integration)
* Flexible and maintainable code
* Validation centralized in DTOs

---

## Java Configuration vs XML

* **Traditional XML (`web.xml`)** was used earlier for defining servlet contexts, filters, and beans.
* **Current approach:**

  * Java annotation-based configuration (`@Configuration`, `@EnableWebMvc`, `@ComponentScan`)
  * DispatcherServlet initialized via `web.xml` only
  * All beans, JPA configuration, transaction management, and view resolvers are defined in Java classes

**Benefits:**

* Type safety
* Easier refactoring
* No XML clutter
* IDE-friendly (auto-completion, validation)

---

## DTO & Validation

**Purpose of DTO:**

* Separates UI form data from database entities
* Validates user input using **JSR-303 annotations**
* Prevents entities from being directly exposed to the UI

**Example: `UserDTO.java`**

```java
public class UserDTO {

    @NotBlank(message = "Name is required")
    @Size(min = 2, max = 50, message = "Name must be 2-50 characters")
    private String name;

    @NotBlank(message = "Email is required")
    @Email(message = "Email should be valid")
    private String email;

    // getters & setters
}
```

**Controller binding example:**

```java
@PostMapping("/add")
public String addUser(@Valid @ModelAttribute("userDTO") UserDTO userDTO,
                      BindingResult result,
                      Model model) {
    if (result.hasErrors()) {
        model.addAttribute("users", service.getAllUsers());
        return "userForm";
    }
    service.addUser(userDTO);
    return "redirect:/";
}
```

**JSP form with validation:**

```jsp
<form:form action="add" method="post" modelAttribute="userDTO">
    Name: <form:input path="name"/>
    <form:errors path="name" cssClass="error"/><br/>

    Email: <form:input path="email"/>
    <form:errors path="email" cssClass="error"/><br/>

    <button type="submit">Save</button>
</form:form>
```

---

## Running the Application

1. Clone the repository.
2. Build using Maven:

```bash
mvn clean install
```

3. Deploy on **Apache Tomcat 9** (or any compatible server).
4. Start Tomcat and access the homepage:

```
http://localhost:8080/casestudy/
```

5. Use forms to insert/fetch data from the database (DTOs handle validation).

---

## Branching & Merge Workflow

**Recommended Git workflow for feature development:**

### 1. Clone Repository

```bash
git clone <repository_url>
cd casestudy
```

### 2. Check out `main`

```bash
git checkout main
git pull origin main
```

### 3. Create a Feature Branch

```bash
git checkout -b feature/add-employee-module
```

### 4. Work on Your Feature

* Implement code in Controller/Service/Repository
* Use DTOs for form data validation
* Test locally

### 5. Stage & Commit Changes

```bash
git add .
git commit -m "US1.2: Implement Add Employee feature using DTO"
```

### 6. Push Feature Branch

```bash
git push origin feature/add-employee-module
```

### 7. Create Merge Request / Pull Request

* Open PR from your feature branch → `main`
* Add description, reference user story
* Assign reviewers

### 8. Review & Merge

* After review, merge PR into `main`
* Delete feature branch (optional)

### 9. Update Local `main`

```bash
git checkout main
git pull origin main
```

**Tips:**

* Always work on feature branches, never directly on `main`
* Keep commits small and descriptive
* Pull frequently to stay updated

---

## Next Steps / TODO

* Implement **Employee Management Module** using DTOs
* Implement **Compensation Module**
* Add input validations using **JSR-303 annotations**
* Consider using DTOs for all forms to separate entity logic

---

## Notes

* MySQL must be running; update credentials in `PersistanceConfig.java`
* Hibernate `hbm2ddl.auto=update` is for development only

---

## Status

* [x] Spring MVC project setup
* [x] Database connection (MySQL) configured
* [x] JPA/Hibernate configured
* [x] DispatcherServlet configured
* [x] View Resolver for JSP pages
* [x] Home page template ready
* [x] Layered architecture (Controller-Service-Repository) in place
* [x] DTOs with validation implemented
* [x] Branching & merge workflow documented

