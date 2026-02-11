<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<body>

<h2>Compensation</h2>


<form method="post" action="/compensation/add">

    <input type="hidden" name="uid" value="${employee.uid}" />

    Type:
    <select name="type">
        <option value="SALARY">Salary</option>
        <option value="BONUS">Bonus</option>
        <option value="COMMISSION">Commission</option>
        <option value="ALLOWANCE">Allowance</option>
        <option value="ADJUSTMENT">Adjustment</option>
    </select><br/>

    Amount:
    <input type="number" step="0.01" name="amount" /><br/>

    Description:
    <input type="text" name="description" /><br/>

    Month:
    <input type="month" name="payMonth" /><br/>

    <button type="submit">Add</button>

</form>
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
