<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Search Compensation</title>
</head>
<body>

<h2>Search Compensation</h2>

<form method="get" action="${pageContext.request.contextPath}/compensation/search">

    User:
    <select name="userId">
        <option value="">All</option>
        <c:forEach var="user" items="${users}">
            <option value="${user.id}">
                ${user.firstName} ${user.lastName}
            </option>
        </c:forEach>
    </select>

    Date:
    <input type="month" name="date"/>

    Min Amount:
    <input type="number" step="0.01" name="minAmount"/>

    Max Amount:
    <input type="number" step="0.01" name="maxAmount"/>

    Description:
    <input type="text" name="description"/>

    Type:
    <select name="type">
        <option value="">All</option>
        <option value="SALARY">SALARY</option>
        <option value="BONUS">BONUS</option>
    </select>

    Sort By:
    <select name="sortBy">
        <option value="date">Date</option>
        <option value="amount">Amount</option>
    </select>

    Direction:
    <select name="direction">
        <option value="asc">Ascending</option>
        <option value="desc">Descending</option>
    </select>

    <button type="submit">Search</button>

</form>

<hr/>

<table border="1">
    <tr>
        <th>ID</th>
        <th>User</th>
        <th>Amount</th>
        <th>Type</th>
        <th>Date</th>
        <th>Description</th>
    </tr>

    <c:forEach var="comp" items="${compensations}">
        <tr>
            <td>${comp.compensationId}</td>
            <td>${comp.user.firstName} ${comp.user.lastName}</td>
            <td>${comp.amount}</td>
            <td>${comp.type}</td>
            <td>${comp.date}</td>
            <td>${comp.description}</td>
        </tr>
    </c:forEach>
</table>

<br/>

<c:forEach begin="0" end="${totalPages - 1}" var="i">
    <a href="?page=${i}">${i + 1}</a>
</c:forEach>

</body>
</html>
