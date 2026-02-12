<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Search</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; }
        .search-box { background: #f2f6fa; padding: 15px; border-radius: 6px; width: 420px; margin-bottom: 25px; }
        label { display: inline-block; width: 110px; font-weight: bold; }
        input[type=text] { padding: 6px; width: 230px; margin-bottom: 10px; }
        button { padding: 8px 16px; background: #0058a3; color: #fff; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background: #003d73; }
        table { width: 90%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 10px; border: 1px solid #ccc; text-align: left; }
        th { background-color: #e4eef5; }
    </style>
</head>
<body>

<h2>Search Users</h2>

<div class="search-box">
    <form method="get" action="${pageContext.request.contextPath}/user/search">
        <label>First Name:</label>
        <input type="text" name="firstName" value="${firstName}"/>
        <br/>

        <label>Last Name:</label>
        <input type="text" name="lastName" value="${lastName}"/>
        <br/>

        <label>Position:</label>
        <input type="text" name="position" value="${position}"/>
        <br/>

        <button type="submit">Search</button>
    </form>
</div>

<c:if test="${not empty users}">
    <h3>Results</h3>
    <table>
        <thead>
        <tr>
            <th>First</th>
            <th>Middle</th>
            <th>Last</th>
            <th>Position</th>
            <th>Birth Date</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${users}" var="u">
            <tr>
                <td>${u.firstName}</td>
                <td>${u.middleName}</td>
                <td>${u.lastName}</td>
                <td>${u.position}</td>
                <td>${u.birthDate}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</c:if>

</body>
</html>