<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<table class="table table-bordered table-striped align-middle">
    <thead class="table-dark">
        <tr>
            <th>Type</th>
            <th>Amount (Rs)</th>
            <th>Description</th>
            <th>Date</th>
            <th> Edit </th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="c" items="${compensations}">
            <tr>
                <td>
                    <span class="badge bg-info text-dark">
                        ${c.type}
                    </span>
                </td>
                <td>Rs ${c.amount}</td>
                <td>${c.description}</td>
                <td>${c.date}</td>
				<td><a href="/casestudy/compensation/compensation-edit?id=${ c.compensationId }"> Edit</a></td>
			</tr>
        </c:forEach>

        <c:if test="${empty compensations}">
            <tr>
                <td colspan="4" class="text-center text-muted">
                    No compensation records found for this month.
                </td>
            </tr>
        </c:if>
    </tbody>
</table>
