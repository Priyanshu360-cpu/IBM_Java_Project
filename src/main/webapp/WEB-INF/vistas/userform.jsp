<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<body>

<h2>Add User</h2>
<form:form action="${pageContext.request.contextPath}/user/add" method="post" modelAttribute="userDTO">
    First Name: <form:input path="firstName"/>
    <form:errors path="firstName" cssClass="error"/>
    <br/>
    
    Middle Name: <form:input path="middleName"/>
    <form:errors path="middleName" cssClass="error"/>
    <br/>
    
    Last Name: <form:input path="lastName"/>
    <form:errors path="lastName" cssClass="error"/>
    <br/>
    
    Date of Birth: <form:input path="birthDate" type="date"/>
    <form:errors path="birthDate" cssClass="error"/>
    <br/>
    
    Position: <form:input path="position" type="text"/>
    <form:errors path="position" cssClass="error"/>
    <br/>

    <button type="submit">Save</button>
</form:form>

<h2>Users</h2>
<ul>
    <c:forEach items="${users}" var="u">
        <li>${u.firstName} - ${u.middleName} - ${u.lastName} - ${ u.birthDate }</li>
    </c:forEach>
</ul>

<style>
    .error { color:red; }
</style>

</body>
</html>