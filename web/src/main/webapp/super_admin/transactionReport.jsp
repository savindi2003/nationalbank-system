<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login Audit Report</title>
    <link rel="stylesheet" href="../css/style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav>
    <ul>
        <li><a href="${pageContext.request.contextPath}/super_admin/superAdminDashboard" class="active">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/super_admin/view_interest_rates">Interest Rate</a></li>
        <li><a href="${pageContext.request.contextPath}/super_admin/transactionReport">Audit Logs</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/system_health.jsp">System Health</a></li>
    </ul>
</nav>

<div class="container mt-5">
    <h2>Transaction Report</h2>

    <a href="${pageContext.request.contextPath}/super_admin/transactionPdf" class="btn btn-success mb-3">
        Download PDF
    </a>

    <table class="table table-bordered">
        <thead>
        <tr>
            <th>ID</th>
            <th>Account</th>
            <th>Type</th>
            <th>Amount</th>
            <th>Date</th>
            <th>Performed By</th>
            <th>Target Account</th>
            <th>Description</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="t" items="${transactions}">
            <tr>
                <td>${t.id}</td>
                <td>${t.accountNumber}</td>
                <td>${t.type}</td>
                <td>${t.amount}</td>
                <td>${t.dateTime}</td>
                <td>${t.performedByUsername}</td>
                <td>${t.targetAccountNumber}</td>
                <td>${t.description}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
