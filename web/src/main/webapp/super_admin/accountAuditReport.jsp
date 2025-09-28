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
    <h2>Bank Account Audit Trail</h2>

    <a href="${pageContext.request.contextPath}/super_admin/accountAuditPdf" class="btn btn-success mb-3">
        Download PDF
    </a>

    <table class="table table-bordered">
        <thead>
        <tr>
            <th>Performed By</th>
            <th>Account Number</th>
            <th>Action</th>
            <th>Time</th>
            <th>IP</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="audit" items="${audits}">
            <tr>
                <td>${audit.performedByUsername} (#${audit.performedBy})</td>
                <td>${audit.accountNumber}</td>
                <td>${audit.actionType}</td>
                <td>${audit.actionTime}</td>
                <td>${audit.ipAddress}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
