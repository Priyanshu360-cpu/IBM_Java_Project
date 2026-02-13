<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Search Compensation</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

    <style>
        body { background-color: #f4f6f9; }
        .card { border-radius: 15px; }
        .table thead { background-color: #343a40; color: white; }
        .pointer { cursor: pointer; }
    </style>
</head>

<body>

<div class="container mt-5">

    <!-- Header -->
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

                <!-- Always Visible Filters -->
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
                        <label class="form-label">Single Month</label>
                        <input type="month" name="date" class="form-control"/>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">From Month</label>
                        <input type="month" name="fromDate" class="form-control"/>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">To Month</label>
                        <input type="month" name="toDate" class="form-control"/>
                    </div>

                </div>

                <!-- Advanced Filters Toggle -->
                <div class="mt-3">
                    <button class="btn btn-outline-secondary" type="button"
                            data-bs-toggle="collapse" data-bs-target="#advancedFilters">
                        <i class="fa fa-filter"></i> Advanced Filters
                    </button>
                </div>

                <!-- Collapsible Advanced Filters -->
                <div class="collapse mt-3" id="advancedFilters">
                    <div class="row g-3">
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
                    </div>
                </div>

                <!-- Buttons -->
                <div class="mt-4 text-end">
                    <button type="submit" class="btn btn-primary">
                        <i class="fa fa-search"></i> Search
                    </button>
                    <a href="${pageContext.request.contextPath}/searchcompensation" class="btn btn-secondary">
                        <i class="fa fa-eraser"></i> Clear
                    </a>
                </div>

            </form>
        </div>
    </div>

    <!-- RESULTS TABLE: MONTH-WISE SUMMARY -->
    <div class="card shadow-sm">
        <div class="card-header bg-secondary text-white">
            <i class="fa fa-table"></i> Summary Results
        </div>
        <div class="card-body table-responsive">
            <table class="table table-hover table-bordered align-middle">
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
                            <button class="btn btn-link fw-bold pointer"
                                    data-bs-toggle="modal"
                                    data-bs-target="#detailModal"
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

<!-- ================= MODAL ================= -->
<div class="modal fade" id="detailModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-xl modal-dialog-centered">
        <div class="modal-content shadow">
            <div class="modal-header bg-dark text-white">
                <h5 class="modal-title">Compensation Details</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="modalBody">
                <!-- Detailed compensation table will load here -->
            </div>
        </div>
    </div>
</div>

<!-- ================= SCRIPTS ================= -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
function loadDetails(userId, month) {
    if (!userId || !month) {
        console.error("Missing userId or month:", userId, month);
        return;
    }

    // Load JSP fragment for modal
    let url = `${window.location.origin}/casestudy/details?userId=${userId}&month=${month}`;
    fetch(url)
        .then(response => {
            if (!response.ok) throw new Error("HTTP error " + response.status);
            return response.text(); // HTML fragment
        })
        .then(html => {
            document.getElementById("modalBody").innerHTML = html;
            var modal = new bootstrap.Modal(document.getElementById('detailModal'));
            modal.show();
        })
        .catch(err => console.error(err));
}
</script>

</body>
</html>
