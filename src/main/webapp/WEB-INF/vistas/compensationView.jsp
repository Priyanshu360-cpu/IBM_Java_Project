<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Compensation Management</title>

<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f4f6f9;
    margin: 0;
    padding: 0;
}

.container {
    width: 95%;
    max-width: 1200px;
    margin: 50px auto;
}

.text-center {
    text-align: center;
}

.text-muted {
    color: #777;
}

.row {
    display: flex;
    gap: 30px;
    flex-wrap: wrap;
}

.col-4 {
    flex: 1 1 30%;
    min-width: 300px;
}

.col-8 {
    flex: 1 1 65%;
    min-width: 400px;
}

.card {
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    overflow: hidden;
}

.card-header {
    padding: 15px 20px;
    font-weight: 600;
    color: white;
}

.bg-dark {
    background-color: #343a40;
}

.bg-secondary {
    background-color: #6c757d;
}

.card-body {
    padding: 25px;
}

label {
    display: block;
    margin-bottom: 6px;
    font-weight: 600;
}

input, select {
    width: 100%;
    padding: 8px 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 14px;
    margin-bottom: 5px;
}

input:focus, select:focus {
    border-color: #007bff;
    outline: none;
    box-shadow: 0 0 5px rgba(0,123,255,0.3);
}

.error {
    color: #dc3545;
    font-size: 13px;
    margin-bottom: 10px;
}

.btn {
    display: inline-block;
    padding: 10px;
    border-radius: 6px;
    border: none;
    cursor: pointer;
    font-size: 14px;
    width: 100%;
    background-color: #007bff;
    color: white;
    transition: 0.3s;
}

.btn:hover {
    background-color: #0056b3;
}

iframe {
    width: 100%;
    height: 600px;
    border: none;
    border-radius: 10px;
}
</style>
</head>

<body>
<c:if test="${param.success == 'true'}">
    <script>
        alert("Compensation added successfully!");
    </script>
</c:if>

<div class="container">

    <div class="text-center">
        <h2>    <a href="/casestudy" style="text-decoration:none; margin-right:10px;">
        ←
    </a>
        Compensation Management</h2>
        <p class="text-muted">Employee ID: ${userId}</p>
    </div>

    <div class="row">

        <!-- Left Side Form -->
        <div class="col-4">
            <div class="card">
                <div class="card-header bg-dark">
                    Add Compensation
                </div>

                <div class="card-body">

                    <form:form method="post"
                        modelAttribute="compensationDTO"
                        action="${pageContext.request.contextPath}/compensation/add">

                        <form:hidden path="userId" value="${userId}" />

                        <label>Type</label>
                        <form:select path="type">
                            <form:option value="SALARY" label="Salary" />
                            <form:option value="BONUS" label="Bonus" />
                            <form:option value="COMMISSION" label="Commission" />
                            <form:option value="ALLOWANCE" label="Allowance" />
                            <form:option value="ADJUSTMENT" label="Adjustment" />
                        </form:select>
                        <form:errors path="type" cssClass="error" />

                        <label>Amount (₹)</label>
                        <form:input path="amount" type="number" step="0.01" />
                        <form:errors path="amount" cssClass="error" />

                        <label>Description</label>
                        <form:input path="description" />
                        <form:errors path="description" cssClass="error" />

                        <label>Pay Month</label>
                        <form:input path="date" type="month" />
                        <form:errors path="date" cssClass="error" />

                        <c:if test="${not empty salaryError}">
                            <div class="error">${salaryError}</div>
                        </c:if>

                        <button type="submit" class="btn">
                            Add Compensation
                        </button>

                    </form:form>

                </div>
            </div>
        </div>

        <!-- Right Side History -->
        <div class="col-8">
            <div class="card">
                <div class="card-header bg-secondary">
                    Compensation History
                </div>
                <div class="card-body">

                    <iframe
                        src="${pageContext.request.contextPath}/compensation/searchcompensation?userId=${userId}">
                    </iframe>

                </div>
            </div>
        </div>

    </div>

</div>

</body>
</html>
