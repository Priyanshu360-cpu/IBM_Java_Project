<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Compensation Edit Page</title>
</head>
<body>
	<form method="post"
		action="${pageContext.request.contextPath}/compensation/edit">

<input type="hidden" name="id" value="${ compensationId }" />

		<div class="mb-3">
			<label class="form-label">Type</label> <select name="type"
				class="form-select" required>

				<option value="SALARY"
					${compensation.type == 'SALARY' ? 'selected' : ''}>Salary
				</option>

				<option value="BONUS"
					${compensation.type == 'BONUS' ? 'selected' : ''}>Bonus</option>

				<option value="COMMISSION"
					${compensation.type == 'COMMISSION' ? 'selected' : ''}>
					Commission</option>

				<option value="ALLOWANCE"
					${compensation.type == 'ALLOWANCE' ? 'selected' : ''}>
					Allowance</option>

				<option value="ADJUSTMENT"
					${compensation.type == 'ADJUSTMENT' ? 'selected' : ''}>
					Adjustment</option>

			</select>

		</div>

		<div class="mb-3">
			<label class="form-label">Amount (₹)</label> <input type="number"
				step="0.01" name="amount" class="form-control" required value="${ compensation.amount }" />
		</div>

		<div class="mb-3">
			<label class="form-label">Description</label> <input type="text"
				name="description" class="form-control" value="${ compensation.description }" />
		</div>

		<div class="mb-3">
			<label class="form-label">Pay Month</label> <input type="month"
				name="date" class="form-control" required value="${ compensation.date }" />
		</div>

		<button type="submit" class="btn btn-primary w-100">
			<i class="fa fa-plus"></i> Edit Compensation
		</button>

	</form>
</body>
</html>