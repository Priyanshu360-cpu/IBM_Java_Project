<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<body>

<h2>Add User</h2>
<form:form action="add" method="post" modelAttribute="userDTO">
    Name: <form:input path="name"/>
    <form:errors path="name" cssClass="error"/>
    <br/>

    Email: <form:input path="email"/>
    <form:errors path="email" cssClass="error"/>
    <br/>

    <button type="submit">Save</button>
</form:form>

<h2>Users</h2>
<ul>
    <c:forEach items="${users}" var="u">
        <li>${u.name} - ${u.email}</li>
    </c:forEach>
</ul>

<style>
    .error { color:red; }
</style>

</body>
</html>
