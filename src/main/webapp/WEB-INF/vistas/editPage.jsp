<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit User Page </title>
</head>
<body>
    <div class="card">
        <h2>Add New User</h2>

        <form:form action="${pageContext.request.contextPath}/user/edit"
                   method="post"
                   modelAttribute="userDTO">

            <div class="form-group">
                <label>First Name</label>
                <form:input path="firstName" type="text" value="${ user.firstName }"/>
                <form:errors path="firstName" cssClass="error"/>
               
            </div>
<input type="hidden" name="id" value="${ id }" />

            <div class="form-group">
                <label>Middle Name</label>
                <form:input path="middleName" type="text" value="${ user.middleName }"/>
                <form:errors path="middleName" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Last Name</label>
                <form:input path="lastName" type="text" value="${ user.lastName}"/>
                <form:errors path="lastName" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Date of Birth</label>
                <form:input path="birthDate" type="date" value="${ user.birthDate }"/>
                <form:errors path="birthDate" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Position</label>
                <form:input path="position" type="text" value="${ user.position }"/>
                <form:errors path="position" cssClass="error"/>
            </div>

            <button type="submit" class="btn">Save User</button>

        </form:form>
    </div>
</body>
</html>