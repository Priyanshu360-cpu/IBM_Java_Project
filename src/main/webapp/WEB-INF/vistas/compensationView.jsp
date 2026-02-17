<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Compensation Management</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }
        .card {
            border-radius: 15px;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <div class="text-center mb-4">
        <h2>Compensation Management</h2>
        <p class="text-muted">Employee ID: ${userId}</p>
    </div>

    <div class="row">

        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">
                    Add Compensation
                </div>

                <div class="card-body">
<form:form method="post"
           modelAttribute="compensationDTO"
           action="${pageContext.request.contextPath}/compensation/add">

    <form:hidden path="userId" value="${userId}" />

    <div class="mb-3">
        <label class="form-label">Type</label>
        <form:select path="type" cssClass="form-select">
            <form:option value="SALARY" label="Salary"/>
            <form:option value="BONUS" label="Bonus"/>
            <form:option value="COMMISSION" label="Commission"/>
            <form:option value="ALLOWANCE" label="Allowance"/>
            <form:option value="ADJUSTMENT" label="Adjustment"/>
        </form:select>
        <form:errors path="type" cssClass="text-danger"/>
    </div>

    <div class="mb-3">
        <label class="form-label">Amount (₹)</label>
        <form:input path="amount"
                    type="number"
                    step="0.01"
                    cssClass="form-control"/>
        <form:errors path="amount" cssClass="text-danger"/>
    </div>

    <div class="mb-3">
        <label class="form-label">Description</label>
        <form:input path="description"
                    cssClass="form-control"/>
        <form:errors path="description" cssClass="text-danger"/>
    </div>

    <div class="mb-3">
        <label class="form-label">Pay Month</label>
        <form:input path="date"
                    type="month"
                    cssClass="form-control"/>
        <form:errors path="date" cssClass="text-danger"/>
    </div>
<c:if test="${not empty salaryError}">
    <div class="text-danger">
        ${salaryError}
    </div>
</c:if>
    <button type="submit"
            class="btn btn-primary w-100">
        <i class="fa fa-plus"></i> Add Compensation
    </button>

</form:form>


                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white">
                    Compensation History
                </div>
                <div class="card-body">

    <iframe 
        src="${pageContext.request.contextPath}/searchcompensation?userId=${userId}"
        width="100%"
        height="600px"
        style="border:none; border-radius:10px;">
    </iframe>

</div>
<!-- 
<script>
fetch('${pageContext.request.contextPath}/searchcompensation?userId=${userId}')
    .then(response => response.text())
    .then(data => {
        document.getElementById("compensationContainer").innerHTML = data;
    });
</script>
 -->
                
            </div>
        </div>

    </div>
</div>

</body>
</html>
