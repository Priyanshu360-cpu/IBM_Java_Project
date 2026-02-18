<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Search Compensation</title>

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

.text-center { text-align: center; }
.text-muted { color: #777; }

.card {
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    margin-bottom: 30px;
    overflow: hidden;
}

.card-header {
    padding: 15px 20px;
    font-weight: 600;
    color: #fff;
}

.bg-dark { background-color: #343a40; }
.bg-secondary { background-color: #6c757d; }

.card-body { padding: 25px; }

.row {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
}

.col-3 { flex: 1 1 calc(25% - 20px); min-width: 220px; }
.col-4 { flex: 1 1 calc(33% - 20px); min-width: 250px; }
.col-2 { flex: 1 1 calc(16% - 20px); min-width: 180px; }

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
}

input:focus, select:focus {
    border-color: #007bff;
    outline: none;
    box-shadow: 0 0 5px rgba(0,123,255,0.3);
}

.btn {
    padding: 8px 16px;
    border-radius: 6px;
    border: none;
    cursor: pointer;
    font-size: 14px;
    text-decoration: none;
    display: inline-block;
    transition: 0.3s;
}

.btn-primary {
    background-color: #007bff;
    color: white;
}

.btn-primary:hover { background-color: #0056b3; }

.btn-secondary {
    background-color: #6c757d;
    color: white;
}

.btn-secondary:hover { background-color: #545b62; }

.btn-outline {
    background: white;
    border: 1px solid #6c757d;
    color: #6c757d;
}

.btn-outline:hover {
    background: #6c757d;
    color: white;
}

.text-end { text-align: right; }

table {
    width: 100%;
    border-collapse: collapse;
}

table th, table td {
    padding: 10px;
    border: 1px solid #ddd;
}

table th {
    background-color: #343a40;
    color: white;
}

table tr:nth-child(even) {
    background-color: #f2f2f2;
}

.pointer { cursor: pointer; }

/* Collapse */
.collapse {
    display: none;
}

/* Modal */
.modal {
    display: none;
    position: fixed;
    z-index: 1000;
    inset: 0;
    background: rgba(0,0,0,0.5);
    justify-content: center;
    align-items: center;
}

.modal-content {
    background: white;
    width: 90%;
    max-width: 1000px;
    border-radius: 12px;
    overflow: hidden;
}

.modal-header {
    padding: 15px 20px;
    background-color: #343a40;
    color: white;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.modal-body {
    padding: 20px;
}

.close-btn {
    background: none;
    border: none;
    font-size: 18px;
    color: white;
    cursor: pointer;
}
</style>
</head>

<body>
<c:if test="${param.editsuccess == 'true'}">
    <script>
        alert("Compensation Edited successfully!");
    </script>
</c:if>
<div class="container">

    <div class="text-center">
        <h2>  <a href="/casestudy" style="text-decoration:none; margin-right:10px;">
        ←
    </a>Compensation Search</h2>
        <p class="text-muted">Search and Filter Employee Compensation Records</p>
    </div>

    <div class="card">
        <div class="card-header bg-dark">Search Filters</div>
        <div class="card-body">

            <form method="get"
                action="${pageContext.request.contextPath}/compensation/searchcompensation">

                <div class="row">
                    <div class="col-3">
                        <label>Employee</label>
                        <select name="userId">
                            <option value="">All</option>
                            <c:forEach var="user" items="${users}">
                                <option value="${user.id}">
                                    ${user.firstName} ${user.lastName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-3">
                        <label>Single Month</label>
                        <input type="month" name="date"/>
                    </div>

                    <div class="col-3">
                        <label>From Month</label>
                        <input type="month" name="fromDate"/>
                    </div>

                    <div class="col-3">
                        <label>To Month</label>
                        <input type="month" name="toDate"/>
                    </div>
                </div>

                <div style="margin-top:20px;">
                    <button type="button" class="btn btn-outline"
                        onclick="toggleAdvanced()">
                        Advanced Filters
                    </button>
                </div>

                <div class="collapse" id="advancedFilters" style="margin-top:20px;">
                    <div class="row">
                        <div class="col-3">
                            <label>Min Amount</label>
                            <input type="number" step="0.01" name="minAmount"/>
                        </div>
                        <div class="col-3">
                            <label>Max Amount</label>
                            <input type="number" step="0.01" name="maxAmount"/>
                        </div>
                        <div class="col-4">
                            <label>Description</label>
                            <input type="text" name="description"/>
                        </div>
                        <div class="col-2">
                            <label>Type</label>
                            <select name="type">
                                <option value="">All</option>
                                <option value="SALARY">Salary</option>
                                <option value="BONUS">Bonus</option>
                                <option value="COMMISSION">Commission</option>
                                <option value="ALLOWANCE">Allowance</option>
                                <option value="ADJUSTMENT">Adjustment</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div style="margin-top:30px;" class="text-end">
                    <button type="submit" class="btn btn-primary">Search</button>
                    <a href="${pageContext.request.contextPath}/compensation/searchcompensation"
                       class="btn btn-secondary">Clear</a>
                </div>

            </form>
        </div>
    </div>

    <div class="card">
        <div class="card-header bg-secondary">Summary Results</div>
        <div class="card-body">
            <table>
                <thead>
                    <tr>
                        <th>User ID</th>
                        <th>Employee</th>
                        <th>Month</th>
                        <th>Total Compensation</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="s" items="${summaryList}">
                        <tr>
                            <td>${s.userId}</td>
                            <td>${s.firstName} ${s.lastName}</td>
                            <td>${s.month}</td>
                            <td>
                                <button class="btn pointer"
                                    onclick="loadDetails('${s.userId}', '${s.month}')">
                                    Rs ${s.totalAmount}
                                </button>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty summaryList}">
                        <tr>
                            <td colspan="4" class="text-center text-muted">
                                No records found.
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

</div>

<!-- Modal -->
<div class="modal" id="detailModal">
    <div class="modal-content">
        <div class="modal-header">
            <span>Compensation Details</span>
            <button class="close-btn" onclick="closeModal()">×</button>
        </div>
        <div class="modal-body" id="modalBody"></div>
    </div>
</div>

<script>
function toggleAdvanced() {
    const section = document.getElementById("advancedFilters");
    section.style.display = section.style.display === "block" ? "none" : "block";
}

function loadDetails(userId, month) {
    let url = `${window.location.origin}/casestudy/compensation/details?userId=` 
              + userId + "&month=" + month;

    fetch(url)
        .then(res => res.text())
        .then(html => {
            document.getElementById("modalBody").innerHTML = html;
            document.getElementById("detailModal").style.display = "flex";
        });
}

function closeModal() {
    document.getElementById("detailModal").style.display = "none";
    document.getElementById("modalBody").innerHTML = "";
}
</script>

</body>
</html>
