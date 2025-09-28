<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CSO Dashboard - Core Banking System</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        .dashboard-header { display: flex; justify-content: space-between; align-items: center; }
        .dashboard-cards { display: flex; flex-wrap: wrap; gap: 20px; margin-top: 20px; }
        .card { background: #fff; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); padding: 20px; flex: 1; min-width: 200px; display: flex; justify-content: space-between; align-items: center; }
        .card-content h3 { margin: 0; }
        .quick-actions { margin-top: 30px; }
        .quick-actions a { margin-right: 15px; }
    </style>
</head>
<body>
<header>
    <div class="dashboard-header">
        <h1 style="margin-left: 10px">Core Banking System - CSO Dashboard</h1>
        <div>
            <p>Welcome, <b>${pageContext.request.userPrincipal.name}</b> | Branch: <b>Main Branch</b></p>
            <a style="color: white" href="${pageContext.request.contextPath}/logout">Logout</a>
        </div>
    </div>
</header>

<nav>
    <ul>
        <li><a href="${pageContext.request.contextPath}/user_cs/index.jsp" class="active">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/user_cs/add_customer.jsp">New Customer</a></li>
        <li><a href="${pageContext.request.contextPath}/user_cs/CustomerManagementServlet">Manage Customers</a></li>
        <li><a href="${pageContext.request.contextPath}/user_cs/scheduled_transfers.jsp">New Schedule</a></li>
        <li><a href="${pageContext.request.contextPath}/user_cs/scheduledTransfers">Scheduled Fund Transfer List</a></li>
    </ul>
</nav>

<div class="container">
    <h2>Today Account Overview</h2>
    <div class="dashboard-cards">
        <div class="card">
            <div class="card-content">
                <h3>New Accounts Today</h3>
                <p>${newAccountsToday}</p> <!-- Dynamic -->
            </div>
            <div class="card-icon"><i class="fas fa-user-plus"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Pending Requests</h3>
                <p>${pendingRequests}</p> <!-- Dynamic -->
            </div>
            <div class="card-icon"><i class="fas fa-tasks"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Open Complaints</h3>
                <p>${openComplaints}</p> <!-- Dynamic -->
            </div>
            <div class="card-icon"><i class="fas fa-exclamation-circle"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Recently Updated</h3>
                <p>${recentUpdatesCount}</p> <!-- Dynamic -->
            </div>
            <div class="card-icon"><i class="fas fa-edit"></i></div>
        </div>
    </div>

    <h3>Quick Actions</h3>
    <div class="quick-actions">
        <a href="${pageContext.request.contextPath}/user_cs/add_customer.jsp" class="button">Open New Account</a>
        <a href="${pageContext.request.contextPath}/user_cs/CustomerManagementServlet" class="button button-secondary">Manage Customers</a>
        <a href="${pageContext.request.contextPath}/cso/requests.jsp" class="button">Handle Requests</a>
        <a href="${pageContext.request.contextPath}/cso/complaints.jsp" class="button">Handle Complaints</a>
    </div>



</div>

<footer>
    <p>&copy; 2025 Core Banking System. All rights reserved.</p>
</footer>
</body>
</html>
