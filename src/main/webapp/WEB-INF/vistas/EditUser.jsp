<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Management</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #f4f6f9;
        margin: 0;
        padding: 0;
    }

    .container {
        width: 90%;
        max-width: 1000px;
        margin: 40px auto;
    }

    .card {
        background: #ffffff;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        margin-bottom: 30px;
    }

    h2 {
        margin-top: 0;
        margin-bottom: 20px;
        color: #333;
        border-bottom: 2px solid #007bff;
        padding-bottom: 10px;
    }

    .form-group {
        margin-bottom: 15px;
    }

    label {
        display: block;
        font-weight: 600;
        margin-bottom: 6px;
        color: #444;
    }

    input[type="text"],
    input[type="date"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
        transition: 0.3s;
    }

    input:focus {
        border-color: #007bff;
        outline: none;
        box-shadow: 0 0 5px rgba(0,123,255,0.3);
    }

    .error {
        color: #e74c3c;
        font-size: 13px;
        margin-top: 5px;
        display: block;
    }

    .btn {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 10px 18px;
        font-size: 14px;
        border-radius: 6px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        background-color: #0056b3;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    table th, table td {
        padding: 10px;
        border: 1px solid #ddd;
        text-align: left;
        font-size: 14px;
    }

    table th {
        background-color: #007bff;
        color: white;
    }

    table tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    a.edit, a.delete {
        text-decoration: none;
        color: white;
        padding: 5px 10px;
        border-radius: 5px;
        font-size: 13px;
    }

    a.edit {
        background-color: #28a745;
    }

    a.delete {
        background-color: #dc3545;
    }

</style>
</head>
<body>

<div class="container">

    <!-- Add / Edit User Form -->
    <div class="card">
        <h2>
            <c:choose>
                <c:when test="${not empty userDTO.id}">
                    Edit User Details
                </c:when>
                <c:otherwise>
                    Add New User
                </c:otherwise>
            </c:choose>
        </h2>

        <form:form action="${pageContext.request.contextPath}/user/saveOrUpdate"
                   method="post"
                   modelAttribute="userDTO">

            <form:hidden path="id"/>

            <div class="form-group">
                <label>First Name</label>
                <form:input path="firstName" type="text"/>
                <form:errors path="firstName" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Middle Name</label>
                <form:input path="middleName" type="text"/>
                <form:errors path="middleName" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Last Name</label>
                <form:input path="lastName" type="text"/>
                <form:errors path="lastName" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Date of Birth</label>
                <form:input path="birthDate" type="date"/>
                <form:errors path="birthDate" cssClass="error"/>
            </div>

            <div class="form-group">
                <label>Position</label>
                <form:input path="position" type="text"/>
                <form:errors path="position" cssClass="error"/>
            </div>

            <button type="submit" class="btn">
                <c:choose>
                    <c:when test="${not empty userDTO.id}">
                        Update User
                    </c:when>
                    <c:otherwise>
                        Add User
                    </c:otherwise>
                </c:choose>
            </button>
        </form:form>
    </div>

    <!-- User List Table -->
    <div class="card">
        <h2>All Users</h2>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>First Name</th>
                    <th>Middle Name</th>
                    <th>Last Name</th>
                    <th>DOB</th>
                    <th>Position</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${users}" var="user">
                    <tr>
                        <td>${user.id}</td>
                        <td>${user.firstName}</td>
                        <td>${user.middleName}</td>
                        <td>${user.lastName}</td>
                        <td>${user.birthDate}</td>
                        <td>${user.position}</td>
                        <td>
                            <a class="edit" href="${pageContext.request.contextPath}/user/edit/${user.id}">Edit</a>
                            <a class="delete" href="${pageContext.request.contextPath}/user/delete/${user.id}">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

</div>

</body>
</html>
