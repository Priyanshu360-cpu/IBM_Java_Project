<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<body>

<h2>Compensation</h2>
<ul>
    <c:forEach items="${compensation}" var="u">
        <li>${u.date} - ${u.uid} - ${u.description} - ${ u.type }</li>
    </c:forEach>
</ul>

<style>
    .error { color:red; }
</style>

</body>
</html>
