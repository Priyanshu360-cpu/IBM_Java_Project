<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Compensation Management</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome Icons -->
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

    <!-- Page Header -->
    <div class="text-center mb-4">
        <h2>Compensation Management</h2>
        <p class="text-muted">Employee ID: ${userId}</p>
    </div>

    <div class="row">

        <!-- ADD COMPENSATION FORM -->
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">
                    Add Compensation
                </div>

                <div class="card-body">

                    <form method="post"
                          action="${pageContext.request.contextPath}/compensation/add">

                        <input type="hidden" name="userId" value="${userId}" />

                        <!-- Type -->
                        <div class="mb-3">
                            <label class="form-label">Type</label>
                            <select name="type" class="form-select" required>
                                <option value="SALARY">Salary</option>
                                <option value="BONUS">Bonus</option>
                                <option value="COMMISSION">Commission</option>
                                <option value="ALLOWANCE">Allowance</option>
                                <option value="ADJUSTMENT">Adjustment</option>
                            </select>
                        </div>

                        <!-- Amount -->
                        <div class="mb-3">
                            <label class="form-label">Amount (₹)</label>
                            <input type="number"
                                   step="0.01"
                                   name="amount"
                                   class="form-control"
                                   required />
                        </div>

                        <!-- Description -->
                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <input type="text"
                                   name="description"
                                   class="form-control" />
                        </div>

                        <!-- Pay Month -->
                        <div class="mb-3">
                            <label class="form-label">Pay Month</label>
                            <input type="month"
                                   name="date"
                                   class="form-control"
                                   required />
                        </div>

                        <button type="submit"
                                class="btn btn-primary w-100">
                            <i class="fa fa-plus"></i> Add Compensation
                        </button>

                    </form>

                </div>
            </div>
        </div>

        <!-- COMPENSATION TABLE -->
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white">
                    Compensation History
                </div>

                <div class="card-body table-responsive">

                    <table class="table table-hover table-bordered align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th>Date</th>
                                <th>User ID</th>
                                <th>Description</th>
                                <th>Type</th>
                                <th>Amount</th>
                                <th>Action</th>
                            </tr>
                        </thead>

                        <tbody>
                            <c:forEach items="${compensation}" var="c">
                                <tr>
                                    <td>${c.date}</td>
                                    <td>${c.user.id}</td>
                                    <td>${c.description}</td>
                                    <td>
                                        <span class="badge bg-info text-dark">
                                            ${c.type}
                                        </span>
                                    </td>
                                    <td>₹ ${c.amount}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/compensation/edit/${c.id}"
                                           class="btn btn-sm btn-warning">
                                            <i class="fa fa-edit"></i> Edit
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>

                            <c:if test="${empty compensation}">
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

            <!-- EDIT FORM (Only shows when editMode = true) -->
            <c:if test="${editMode}">
                <div class="card mt-4 shadow-sm">
                    <div class="card-header bg-warning text-dark">
                        Edit Compensation
                    </div>

                    <div class="card-body">

                        <form method="post"
                              action="${pageContext.request.contextPath}/compensation/update">

                            <input type="hidden" name="id" value="${editComp.id}" />
                            <input type="hidden" name="userId" value="${userId}" />

                            <!-- Type (Readonly) -->
                            <div class="mb-3">
                                <label class="form-label">Type</label>
                                <input type="text"
                                       class="form-control"
                                       value="${editComp.type}"
                                       readonly />
                            </div>

                            <!-- Date (Readonly) -->
                            <div class="mb-3">
                                <label class="form-label">Pay Month</label>
                                <input type="text"
                                       class="form-control"
                                       value="${editComp.date}"
                                       readonly />
                            </div>

                            <!-- Editable Amount -->
                            <div class="mb-3">
                                <label class="form-label">Amount (₹)</label>
                                <input type="number"
                                       step="0.01"
                                       name="amount"
                                       class="form-control"
                                       value="${editComp.amount}"
                                       required />
                            </div>

                            <!-- Editable Description -->
                            <div class="mb-3">
                                <label class="form-label">Description</label>
                                <input type="text"
                                       name="description"
                                       class="form-control"
                                       value="${editComp.description}"
                                       required />
                            </div>

                            <button type="submit"
                                    class="btn btn-success">
                                <i class="fa fa-save"></i> Update
                            </button>

                            <a href="${pageContext.request.contextPath}/compensation/${userId}"
                               class="btn btn-secondary">
                                Cancel
                            </a>

                        </form>

                    </div>
                </div>
            </c:if>

        </div>

    </div>
</div>

</body>
</html>
