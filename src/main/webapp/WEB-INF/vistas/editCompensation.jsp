<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
	
	    <%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Compensation Edit Page</title>

<style>
.text-danger{
        color: #e74c3c;
        font-size: 13px;
        margin-top: 5px;
        display: block;
}
	body {
		margin: 0;
		padding: 0;
		font-family: 'Segoe UI', sans-serif;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
		min-height: 100vh;
		display: flex;
		align-items: center;
		justify-content: center;
	}

	.card {
		background: #ffffff;
		width: 420px;
		padding: 35px;
		border-radius: 15px;
		box-shadow: 0 20px 40px rgba(0,0,0,0.25);
		animation: fadeIn 0.4s ease-in-out;
	}

	.card h2 {
		text-align: center;
		margin-bottom: 25px;
		color: #333;
		font-weight: 600;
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

	input, select {
		width: 100%;
		padding: 10px 12px;
		border-radius: 8px;
		border: 1px solid #ccc;
		font-size: 14px;
		transition: all 0.3s ease;
		box-sizing: border-box;
	}

	input:focus, select:focus {
		border-color: #2a5298;
		box-shadow: 0 0 8px rgba(42,82,152,0.3);
		outline: none;
	}

	button {
		width: 100%;
		padding: 12px;
		border-radius: 8px;
		border: none;
		background: linear-gradient(135deg, #1e3c72, #2a5298);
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

	@keyframes fadeIn {
		from { opacity: 0; transform: translateY(15px); }
		to { opacity: 1; transform: translateY(0); }
	}
</style>

</head>

<body>

<c:if test="${param.editsuccess == 'true'}">
    <script>
        alert("Compensation Edited successfully!");
    </script>
</c:if>
	<div class="card">
		<h2>Edit Compensation</h2>
		
<form:form method="post"
           action="${pageContext.request.contextPath}/compensation/edit"
           modelAttribute="compensationDTO">

    <form:hidden path="id" />
<form:hidden path="userId"/>

    <div class="form-group">
        <label>Type</label>
        <form:select path="type" cssClass="form-control">
            <form:option value="" label="-- Select Type --"/>
            <form:option value="SALARY" label="Salary"/>
            <form:option value="BONUS" label="Bonus"/>
            <form:option value="COMMISSION" label="Commission"/>
            <form:option value="ALLOWANCE" label="Allowance"/>
            <form:option value="ADJUSTMENT" label="Adjustment"/>
        </form:select>
        <form:errors path="type" cssClass="text-danger"/>
    </div>

    <div class="form-group">
        <label>Amount (₹)</label>
        <form:input path="amount" type="number" step="0.01" cssClass="form-control"/>
        <form:errors path="amount" cssClass="text-danger"/>
    </div>

    <div class="form-group">
        <label>Description</label>
        <form:input path="description" cssClass="form-control"/>
        <form:errors path="description" cssClass="text-danger"/>
    </div>

    <div class="form-group">
        <label>Pay Month</label>
        <form:input path="date" type="month" cssClass="form-control"/>
        <form:errors path="date" cssClass="text-danger"/>
    </div>
<c:if test="${not empty salaryError}">
    <div class="text-danger">
        ${salaryError}
    </div>
</c:if>
    <button type="submit">Update Compensation</button>
</form:form>


	</div>

</body>
</html>
