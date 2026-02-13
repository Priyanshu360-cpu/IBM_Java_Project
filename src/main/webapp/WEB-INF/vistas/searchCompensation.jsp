<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Search Compensation</title>

    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }
        .card {
            border-radius: 15px;
        }
        .table thead {
            background-color: #343a40;
            color: white;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <!-- Page Header -->
    <div class="text-center mb-4">
        <h2 class="fw-bold">Compensation Search</h2>
        <p class="text-muted">Search and Filter Employee Compensation Records</p>
    </div>

    <!-- SEARCH FORM -->
    <div class="card shadow-sm mb-4">
        <div class="card-header bg-dark text-white">
            <i class="fa fa-search"></i> Search Filters
        </div>

        <div class="card-body">
            <form method="get" action="${pageContext.request.contextPath}/searchcompensation">

                <div class="row g-3">

                    <div class="col-md-3">
                        <label class="form-label">Employee</label>
                        <select name="userId" class="form-select">
                            <option value="">All</option>
                            <c:forEach var="user" items="${users}">
                                <option value="${user.id}">
                                    ${user.firstName} ${user.lastName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">Month</label>
                        <input type="month" name="date" class="form-control"/>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">Min Amount</label>
                        <input type="number" step="0.01" name="minAmount" class="form-control"/>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">Max Amount</label>
                        <input type="number" step="0.01" name="maxAmount" class="form-control"/>
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Description</label>
                        <input type="text" name="description" class="form-control"/>
                    </div>

                    <div class="col-md-2">
                        <label class="form-label">Type</label>
                        <select name="type" class="form-select">
                            <option value="">All</option>
                            <option value="SALARY">Salary</option>
                            <option value="BONUS">Bonus</option>
                            <option value="COMMISSION">Commission</option>
                            <option value="ALLOWANCE">Allowance</option>
                            <option value="ADJUSTMENT">Adjustment</option>
                        </select>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">Sort By</label>
                        <select name="sortBy" class="form-select">
                            <option value="date">Date</option>
                            <option value="amount">Amount</option>
                        </select>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">Direction</label>
                        <select name="direction" class="form-select">
                            <option value="asc">Ascending</option>
                            <option value="desc">Descending</option>
                        </select>
                    </div>

                </div>

                <div class="mt-4 text-end">
                    <button type="submit" class="btn btn-primary">
                        <i class="fa fa-search"></i> Search
                    </button>
                    <a href="${pageContext.request.contextPath}/searchcompensation"
                       class="btn btn-secondary">
                        <i class="fa fa-eraser"></i> Clear
                    </a>
                </div>

            </form>
        </div>
    </div>

    
    <div class="card shadow-sm">
        <div class="card-header bg-secondary text-white">
            <i class="fa fa-table"></i> Search Results
        </div>

        <div class="card-body table-responsive">
            <table class="table table-hover table-bordered align-middle">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Employee</th>
                    <th>Amount (Rs)</th>
                    <th>Type</th>
                    <th>Date</th>
                    <th>Description</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="comp" items="${compensations}">
                    <tr>
                        <td>${comp.compensationId}</td>

                        <td>
                            <button type="button"
                                    class="btn btn-link text-decoration-none fw-bold p-0"
                                    data-bs-toggle="modal"
                                    data-bs-target="#employeeModal${comp.compensationId}">
                                ${comp.user.firstName} ${comp.user.lastName}
                            </button>
                        </td>

                        <td>Rs ${comp.amount}</td>

                        <td>
                            <span class="badge bg-info text-dark">
                                ${comp.type}
                            </span>
                        </td>

                        <td>${comp.date}</td>
                        <td>${comp.description}</td>
                    </tr>
                </c:forEach>

                <c:if test="${empty compensations}">
                    <tr>
                        <td colspan="6" class="text-center text-muted">
                            No compensation records found.
                        </td>
                    </tr>
                </c:if>

                </tbody>
            </table>
        </div>
    </div>

</div>

<!-- ================= MODALS ================= -->
<c:forEach var="comp" items="${compensations}">
    <div class="modal fade"
         id="employeeModal${comp.compensationId}"
         tabindex="-1"
         aria-hidden="true">

        <div class="modal-dialog modal-xl modal-dialog-centered">
            <div class="modal-content shadow">

                <div class="modal-header bg-dark text-white">
                    <h5 class="modal-title">
                        Employee & Compensation Details
                    </h5>
                    <button type="button"
                            class="btn-close btn-close-white"
                            data-bs-dismiss="modal">
                    </button>
                </div>

                <div class="modal-body">
                    <div class="row">

                        <!-- Employee Info -->
                        <div class="col-md-6">
                            <div class="card border-0 shadow-sm p-3 mb-3">
                                <h6 class="fw-bold text-primary mb-3">
                                    <i class="fa fa-user"></i> Employee Information
                                </h6>

                                <p><strong>ID:</strong> ${comp.user.id}</p>
                                <p><strong>Name:</strong> ${comp.user.firstName} ${comp.user.lastName}</p>
                                <p><strong>Position:</strong> ${comp.user.position}</p>
                            </div>
                        </div>

                        <!-- Compensation Info -->
                        <div class="col-md-6">
                            <div class="card border-0 shadow-sm p-3 mb-3">
                                <h6 class="fw-bold text-success mb-3">
                                    <i class="fa fa-money-bill"></i> Compensation Information
                                </h6>

                                <p><strong>Compensation ID:</strong> ${comp.compensationId}</p>
                                <p><strong>Amount:</strong> Rs ${comp.amount}</p>
                                <p><strong>Type:</strong>
                                    <span class="badge bg-info text-dark">
                                        ${comp.type}
                                    </span>
                                </p>
                                <p><strong>Date:</strong> ${comp.date}</p>
                                <p><strong>Description:</strong> ${comp.description}</p>
                            </div>
                        </div>

                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button"
                            class="btn btn-secondary"
                            data-bs-dismiss="modal">
                        Close
                    </button>
                </div>

            </div>
        </div>
    </div>
</c:forEach>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
