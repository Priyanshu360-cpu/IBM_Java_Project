<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<body>

<h2>Add User</h2>
<form action="add" method="post">
    Name: <input type="text" name="name"/><br/>
    Email: <input type="text" name="email"/><br/>
    <button type="submit">Save</button>
</form>

<h2>Users</h2>
<ul>
    <c:forEach items="${users}" var="u">
        <li>${u.name} - ${u.email}</li>
    </c:forEach>
</ul>

</body>
</html>
