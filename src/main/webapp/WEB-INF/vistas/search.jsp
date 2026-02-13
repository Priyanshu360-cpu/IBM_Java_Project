<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Search</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
        }
        .card {
            border-radius: 12px;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <!-- Page Title -->
    <div class="text-center mb-4">
        <h2><i class="fa fa-search"></i> User Search</h2>
        <p class="text-muted">Search employees by name or position</p>
    </div>

    <!-- Search Card -->
    <div class="card shadow-sm mb-4">
        <div class="card-body">

            <form method="get"
                  action="${pageContext.request.contextPath}/search">
                <div class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label">First Name</label>
                        <input type="text"
                               name="firstName"
                               value="${firstName}"
                               class="form-control"
                               placeholder="Enter first name">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Last Name</label>
                        <input type="text"
                               name="lastName"
                               value="${lastName}"
                               class="form-control"
                               placeholder="Enter last name">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Position</label>
                        <input type="text"
                               name="position"
                               value="${position}"
                               class="form-control"
                               placeholder="Enter position">
                    </div>

                </div>

                <div class="text-center mt-4">
                    <button type="submit"
                            class="btn btn-primary px-4">
                        <i class="fa fa-search"></i> Search
                    </button>

                    <a href="${pageContext.request.contextPath}/search"
                       class="btn btn-secondary px-4">
                        <i class="fa fa-refresh"></i> Reset
                    </a>
                </div>

            </form>

        </div>
        
    </div>
    

    <!-- Results Section -->
    <c:if test="${not empty users}">
        <div class="card shadow-sm">
            <div class="card-header bg-dark text-white">
                <i class="fa fa-users"></i> Search Results
            </div>

            <div class="card-body table-responsive">

                <table class="table table-hover table-bordered align-middle">
                    <thead class="table-dark">
                        <tr >
                            <th>First</th>
                            <th>Middle</th>
                            <th>Last</th>
                            <th>Position</th>
                            <th>Birth Date</th>
                        </tr>
                    </thead>

                    <tbody>
                    
                    
                        <c:forEach items="${users}" var="u">
                            <tr onclick="window.location='${pageContext.request.contextPath}/casestudy/search?id=${user.id}'">
                                <td>${u.firstName}</td>
                                <td>${u.middleName}</td>
                                <td>${u.lastName}</td>
                                
                                <td>
                                    <span class="badge bg-info text-dark">
                                        ${u.position}
                                    </span>
                                </td>
                                <td>${u.birthDate}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

            </div>
        </div>
    </c:if>

    <!-- No Results -->
    <c:if test="${empty users and (not empty firstName or not empty lastName or not empty position)}">
        <div class="alert alert-warning text-center mt-3">
            <i class="fa fa-exclamation-circle"></i>
            No users found matching your criteria.
        </div>
    </c:if>

</div>

</body>
</html>
