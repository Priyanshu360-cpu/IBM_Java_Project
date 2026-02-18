<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit User Page</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #667eea, #764ba2);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .card {
        background: #ffffff;
        padding: 40px;
        width: 450px;
        border-radius: 15px;
        box-shadow: 0 20px 40px rgba(0,0,0,0.25);
        animation: fadeIn 0.4s ease-in-out;
    }

    .card h2 {
        text-align: center;
        margin-bottom: 25px;
        font-weight: 600;
        color: #333;
    }

    .form-group {
        margin-bottom: 18px;
    }

    label {
        display: block;
        margin-bottom: 6px;
        font-weight: 500;
        color: #555;
    }

    input[type="text"],
    input[type="date"] {
        width: 100%;
        padding: 10px 12px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
        transition: all 0.3s ease;
        box-sizing: border-box;
    }

    input:focus {
        border-color: #667eea;
        box-shadow: 0 0 8px rgba(102,126,234,0.3);
        outline: none;
    }

    button {
        width: 100%;
        padding: 12px;
        border-radius: 8px;
        border: none;
        background: linear-gradient(135deg, #667eea, #764ba2);
        color: white;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-top: 10px;
    }

    button:hover {
        transform: translateY(-2px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.2);
    }

    .error {
        color: #e63946;
        font-size: 13px;
        margin-top: 4px;
        display: block;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(15px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
    <div class="card">
        <h2> <a href="/casestudy" style="text-decoration:none; margin-right:10px;">
        ←
    </a>Edit Employee</h2>

        <form:form action="${pageContext.request.contextPath}/employee/edit"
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
<c:if test="${not empty duplicateError}">
    <div class="error">
        ${duplicateError}
    </div>
</c:if>
            <button type="submit" class="btn">Save Employee</button>

        </form:form>
    </div>
</body>
</html>