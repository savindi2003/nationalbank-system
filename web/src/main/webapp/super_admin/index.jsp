<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Super Admin Dashboard - Core Banking System</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        .dashboard-header { display: flex; justify-content: space-between; align-items: center; }
        .dashboard-cards { display: flex; flex-wrap: wrap; gap: 20px; margin-top: 20px; }
        .card { background: #fff; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); padding: 20px; flex: 1; min-width: 200px; display: flex; justify-content: space-between; align-items: center; }
        .card-content h3 { margin: 0; }
        .card-content p { margin: 5px 0 0; font-size: 18px; }
        .quick-actions { margin-top: 30px; display: flex; gap: 15px; flex-wrap: wrap; }
        .quick-actions a { padding: 10px 15px; background: #007bff; color: #fff; border-radius: 5px; text-decoration: none; }
        .quick-actions a.button-secondary { background: #28a745; }
        .quick-actions a:hover { opacity: 0.9; }
    </style>
</head>
<body>
<header>
    <div class="dashboard-header">
        <h1 style="margin-left: 10px">National Bank - Super Admin Dashboard</h1>
        <div>
            <p>Welcome, <b>${pageContext.request.userPrincipal.name}</b> | Role: <b>Super Admin</b></p>
            <a style="color: white" href="${pageContext.request.contextPath}/logout">Logout</a>
        </div>
    </div>
</header>

<nav>
    <ul>
        <li><a href="${pageContext.request.contextPath}/super_admin/index.jsp" class="active">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/super_admin/view_interest_rates">Interest Rate</a></li>
        <li><a href="${pageContext.request.contextPath}/super_admin/transactionReport">Audit Logs</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/system_health.jsp">System Health</a></li>
    </ul>
</nav>

<div class="container">
    <h2>Interest Rates</h2>
    <div class="dashboard-cards">
        <div class="card">
            <div class="card-content">
                <h3>Savings Interest Rate</h3>
                <p>${savingsInterest}</p>
            </div>
            <div class="card-icon"><i class="fas fa-piggy-bank"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Fixed Deposit Interest Rate</h3>
                <p>${fixedInterest}</p>
            </div>
            <div class="card-icon"><i class="fas fa-lock"></i></div>
        </div>
    </div>

    <h2 style="margin-top: 40px;">Today's Summary</h2>
    <div class="dashboard-cards">
        <div class="card">
            <div class="card-content">
                <h3>Deposit Count</h3>
                <p>${depositCount}</p>
                <h3>Total Deposits</h3>
                <p>Rs. ${depositAmount}</p>
            </div>
            <div class="card-icon"><i class="fas fa-arrow-down"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Withdraw Count</h3>
                <p>${withdrawCount}</p>
                <h3>Total Withdrawals</h3>
                <p>Rs. ${withdrawAmount}</p>
            </div>
            <div class="card-icon"><i class="fas fa-arrow-up"></i></div>
        </div>
    </div>

    <h2 style="margin-top: 40px;">Active Staff</h2>
    <div class="dashboard-cards">
        <div class="card">
            <div class="card-content">
                <h3>Active Admins</h3>
                <p>
                    <c:forEach var="admin" items="${activeAdmins}">
                        ${admin.username}<br/>
                    </c:forEach>
                </p>
            </div>
            <div class="card-icon"><i class="fas fa-user-shield"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Active Bank Tellers</h3>
                <p>
                    <c:forEach var="teller" items="${activeTellers}">
                        ${teller.username}<br/>
                    </c:forEach>
                </p>
            </div>
            <div class="card-icon"><i class="fas fa-user-tie"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Active Customer Officers</h3>
                <p>
                    <c:forEach var="officer" items="${activeCustomerOfficers}">
                        ${officer.username}<br/>
                    </c:forEach>
                </p>
            </div>
            <div class="card-icon"><i class="fas fa-headset"></i></div>
        </div>
    </div>

    <h3 style="margin-top: 40px;">Quick Actions</h3>
    <div class="quick-actions">
        <a href="${pageContext.request.contextPath}/super_admin/view_interest_rates" class="button button-secondary">Update Interest Rates</a>
        <a href="${pageContext.request.contextPath}/super_admin/accountAuditReport" class="button ">Account Audit</a>
        <a href="${pageContext.request.contextPath}/super_admin/userActionReport" class="button">User Action Logs</a>
        <a href="${pageContext.request.contextPath}/super_admin/loginAuditReport" class="button">Login Audit</a>
        <a href="${pageContext.request.contextPath}/super_admin/transactionReport" class="button">Transaction Audit</a>
    </div>
</div>

<footer>
    <p>&copy; 2025 Core Banking System. All rights reserved.</p>
</footer>
</body>
</html>

