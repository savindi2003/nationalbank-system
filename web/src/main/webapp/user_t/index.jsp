
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Teller Dashboard - Core Banking System</title>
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
        <h1 style="margin-left: 10px">Nationa Bank - Teller Dashboard</h1>
        <div>
            <p>Welcome, <b>${pageContext.request.userPrincipal.name}</b> | Branch: <b>Main Branch</b></p>
            <a style="color: white" href="${pageContext.request.contextPath}/logout">Logout</a>
        </div>
    </div>
</header>

<nav>
    <ul>
        <li><a href="${pageContext.request.contextPath}/user_t/dashboard" class="active">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/user_t/deposit.jsp">Deposit</a></li>
        <li><a href="${pageContext.request.contextPath}/user_t/withdrawals.jsp">Withdraw</a></li>
        <li><a href="${pageContext.request.contextPath}/user_t/fund_transfer.jsp">Transfer</a></li>
    </ul>
</nav>

<div class="container">
    <h2>Today Overview</h2>
    <div class="dashboard-cards">
        <div class="card">
            <div class="card-content">
                <h3>Transactions Processed</h3>
                <p>${todayTransactions}</p> <!-- Dynamic -->
            </div>
            <div class="card-icon"><i class="fas fa-exchange-alt"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Total Cash Deposited</h3>
                <p>Rs. ${todayDeposits}</p> <!-- Dynamic -->
            </div>
            <div class="card-icon"><i class="fas fa-money-bill-wave"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Total Cash Withdrawn</h3>
                <p>Rs. ${todayWithdrawals}</p> <!-- Dynamic -->
            </div>
            <div class="card-icon"><i class="fas fa-hand-holding-usd"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Balance In Drawer</h3>
                <p>Rs. ${drawerBalance}</p> <!-- Dynamic -->
            </div>
            <div class="card-icon"><i class="fas fa-cash-register"></i></div>
        </div>
    </div>

    <h3>Quick Actions</h3>
    <div class="quick-actions">
        <a href="${pageContext.request.contextPath}/user_t/deposit.jsp" class="button">New Deposit</a>
        <a href="${pageContext.request.contextPath}/user_t/withdrawals.jsp" class="button button-secondary">New Withdrawal</a>
        <a href="${pageContext.request.contextPath}/user_t/fund_transfer.jsp" class="button">New Fund Transfer</a>

    </div>


</div>

<footer>
    <p>&copy; 2025 Core Banking System. All rights reserved.</p>
</footer>
</body>
</html>

