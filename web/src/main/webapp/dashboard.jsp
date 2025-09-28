<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Core Banking System</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
<header>
    <h1>Core Banking System</h1>
</header>
<nav>
    <ul>
        <li><a href="dashboard.jsp" class="active">Dashboard</a></li>
        <li><a href="customer_management.jsp">Customer Management</a></li>
        <li><a href="user_t/deposit.jsp">Transaction Management</a></li>
        <li><a href="report_generation.jsp">Report Generation</a></li>
        <li><a href="timer_management.jsp">Timer Management</a></li>
        <li><a href="user_role_management.jsp">User/Role Management</a></li>
        <li><a href="LogoutServlet">Logout</a></li> <%-- Replace 'LogoutServlet' with your actual servlet URL --%>
    </ul>
</nav>
<div class="container">
<%--    <h2>Welcome, <% if (session.getAttribute("username") != null) { %> <%= session.getAttribute("username") %> <% } else { %> Staff Member <% } %>!</h2>--%>
<%--    <p>This is your Core Banking System Dashboard.</p>--%>

    <div class="dashboard-cards">
        <div class="card">
            <div class="card-content">
                <h3>Today's Transactions</h3>
                <p>500</p> <%-- These should be dynamically fetched data from your backend --%>
            </div>
            <div class="card-icon"><i class="fas fa-exchange-alt"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Active Accounts</h3>
                <p>12,500</p> <%-- Dynamic data --%>
            </div>
            <div class="card-icon"><i class="fas fa-users"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Overdue Loans</h3>
                <p>15</p> <%-- Dynamic data --%>
            </div>
            <div class="card-icon"><i class="fas fa-exclamation-triangle"></i></div>
        </div>
        <div class="card">
            <div class="card-content">
                <h3>Scheduled Tasks</h3>
                <p>3</p> <%-- Dynamic data, related to EJB Timers --%>
            </div>
            <div class="card-icon"><i class="fas fa-clock"></i></div>
        </div>
    </div>

    <h3>Quick Actions</h3>
    <div style="margin-top: 20px;">
        <a href="customer_management.jsp?action=create" class="button">Open New Account</a>
        <a href="user_t/deposit.jsp?action=deposit" class="button button-secondary">Process Deposit</a>
        <a href="user_t/deposit.jsp?action=transfer" class="button">Initiate Transfer</a>
    </div>
</div>


<div id="interest-calculation-management" class="page-section" style="display:none;">
    <h2>Automated Interest Calculations</h2>

    <h3>Current Interest Calculation Schedule</h3>
    <div class="form-group">
        <label>Frequency:</label>
        <p>Monthly</p> <%-- Dynamic value from backend --%>
    </div>
    <div class="form-group">
        <label>Scheduled Day/Date:</label>
        <p>1st of every month</p> <%-- Dynamic value --%>
    </div>
    <div class="form-group">
        <label>Scheduled Time:</label>
        <p>00:00 AM (Midnight)</p> <%-- Dynamic value --%>
    </div>
    <div class="form-group">
        <label>Next Run:</label>
        <p>2025-08-01 00:00:00</p> <%-- Dynamic value --%>
    </div>
    <div class="form-group">
        <label>Last Run Status:</label>
        <p class="message success">Completed Successfully at 2025-07-01 00:00:05</p> <%-- Dynamic value --%>
    </div>

    <h3 style="margin-top: 40px;">Update Schedule</h3>
    <form action="InterestCalcServlet" method="post">
        <input type="hidden" name="action" value="updateSchedule">
        <div class="form-group">
            <label for="interestFreq">Frequency:</label>
            <select id="interestFreq" name="frequency" required>
                <option value="MONTHLY">Monthly</option>
                <option value="QUARTERLY">Quarterly</option>
                <option value="ANNUALLY">Annually</option>
            </select>
        </div>
        <div class="form-group">
            <label for="interestDay">Day of Month (1-31):</label>
            <input type="number" id="interestDay" name="dayOfMonth" min="1" max="31" value="1" required>
        </div>
        <div class="form-group">
            <label for="interestTime">Time of Day:</label>
            <input type="time" id="interestTime" name="timeOfDay" value="00:00" required>
        </div>
        <div class="form-group">
            <input type="submit" value="Update Interest Schedule">
        </div>
    </form>

    <h3 style="margin-top: 40px;">Manual Actions</h3>
    <form action="InterestCalcServlet" method="post" style="display:inline-block;">
        <input type="hidden" name="action" value="runNow">
        <input type="submit" value="Run Interest Calculation Now" class="button button-danger" onclick="return confirm('Are you sure you want to manually trigger interest calculation? This may affect all accounts.');">
    </form>
</div>

<%----%>

<div id="end-of-day-operations-management" class="page-section" style="display:none;">
    <h2>End-of-Day Operations Management</h2>

    <h3>Scheduled Daily Tasks Overview</h3>
    <table>
        <thead>
        <tr>
            <th>Task Name</th>
            <th>Scheduled Time</th>
            <th>Last Run</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <tr>
            <td>Daily Balance Consolidation</td>
            <td>00:00 AM</td>
            <td>2025-07-07 00:00:15</td>
            <td><span class="message success">Completed</span></td>
            <td>
                <a href="#" class="button button-secondary" onclick="openTaskScheduleEdit('Daily Balance Consolidation', '00:00')">Edit Schedule</a>
                <form action="EndOfDayServlet" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="runTask" />
                    <input type="hidden" name="taskName" value="DailyBalanceConsolidation" />
                    <input type="submit" value="Run Now" class="button" onclick="return confirm('Confirm run Daily Balance Consolidation now?');" />
                </form>
            </td>
        </tr>
        <tr>
            <td>Log File Purge</td>
            <td>01:00 AM</td>
            <td>2025-07-07 01:00:20</td>
            <td><span class="message success">Completed</span></td>
            <td>
                <a href="#" class="button button-secondary" onclick="openTaskScheduleEdit('Log File Purge', '01:00')">Edit Schedule</a>
                <form action="EndOfDayServlet" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="runTask" />
                    <input type="hidden" name="taskName" value="LogFilePurge" />
                    <input type="submit" value="Run Now" class="button" onclick="return confirm('Confirm run Log File Purge now?');" />
                </form>
            </td>
        </tr>
        <tr>
            <td>Database Backup</td>
            <td>03:00 AM</td>
            <td>2025-07-07 03:00:45</td>
            <td><span class="message success">Completed</span></td>
            <td>
                <a href="#" class="button button-secondary" onclick="openTaskScheduleEdit('Database Backup', '03:00')">Edit Schedule</a>
                <form action="EndOfDayServlet" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="runTask" />
                    <input type="hidden" name="taskName" value="DatabaseBackup" />
                    <input type="submit" value="Run Now" class="button" onclick="return confirm('Confirm run Database Backup now?');" />
                </form>
            </td>
        </tr>
        <%-- More tasks here --%>
        </tbody>
    </table>

    <h3 style="margin-top: 40px;">Edit Task Schedule</h3>
    <form action="EndOfDayServlet" method="post">
        <input type="hidden" name="action" value="updateTaskSchedule">
        <div class="form-group">
            <label for="editTaskName">Select Task:</label>
            <select id="editTaskName" name="taskName" required>
                <option value="DailyBalanceConsolidation">Daily Balance Consolidation</option>
                <option value="LogFilePurge">Log File Purge</option>
                <option value="DatabaseBackup">Database Backup</option>
            </select>
        </div>
        <div class="form-group">
            <label for="editTaskTime">New Scheduled Time:</label>
            <input type="time" id="editTaskTime" name="scheduledTime" value="00:00" required>
        </div>
        <div class="form-group">
            <input type="submit" value="Update Task Schedule">
        </div>
    </form>
    <script>
        // Simple JS function to pre-populate the edit form
        function openTaskScheduleEdit(taskName, scheduledTime) {
            document.getElementById('editTaskName').value = taskName.replace(/\s/g, ''); // Convert 'Daily Balance Consolidation' to 'DailyBalanceConsolidation'
            document.getElementById('editTaskTime').value = scheduledTime;
            // You might want to scroll to the form or show a specific div
        }
    </script>
</div>

<%----%>

<h2 style="margin-top: 40px;">Automated Report Scheduling</h2>

<h3>Schedule New Automated Report</h3>
<form action="ReportSchedulerServlet" method="post">
    <input type="hidden" name="action" value="scheduleReport">
    <div class="form-group">
        <label for="reportTypeToSchedule">Report Type:</label>
        <select id="reportTypeToSchedule" name="reportType" required>
            <option value="AccountStatementBatch">Account Statement Batch</option>
            <option value="DailyTransactionSummary">Daily Transaction Summary</option>
            <option value="WeeklyAuditLog">Weekly Audit Log</option>
            <option value="MonthlyLoanReport">Monthly Loan Report</option>
        </select>
    </div>
    <div class="form-group">
        <label for="reportScheduleFreq">Frequency:</label>
        <select id="reportScheduleFreq" name="frequency" required>
            <option value="DAILY">Daily</option>
            <option value="WEEKLY">Weekly</option>
            <option value="MONTHLY">Monthly</option>
            <option value="ANNUALLY">Annually</option>
        </select>
    </div>
    <div class="form-group">
        <label for="reportScheduleTime">Time of Day:</label>
        <input type="time" id="reportScheduleTime" name="timeOfDay" value="02:00" required>
    </div>
    <div class="form-group">
        <label for="recipientEmail">Recipient Email (Optional):</label>
        <input type="email" id="recipientEmail" name="recipientEmail" placeholder="report.receiver@example.com">
    </div>
    <div class="form-group">
        <input type="submit" value="Schedule Report">
    </div>
</form>

<h3 style="margin-top: 40px;">Scheduled Reports Overview</h3>
<p class="message info">No automated reports scheduled. (Example data below)</p>
<table>
    <thead>
    <tr>
        <th>Report Name</th>
        <th>Frequency</th>
        <th>Next Generation</th>
        <th>Last Generated</th>
        <th>Status</th>
        <th>Actions</th>
    </tr>
    </thead>
    <tbody>
    <tr>
        <td>Daily Transaction Summary</td>
        <td>DAILY</td>
        <td>2025-07-08 02:00:00</td>
        <td>2025-07-07 02:00:10</td>
        <td><span class="message success">Completed</span></td>
        <td>
            <a href="#" class="button button-secondary">Edit Schedule</a>
            <a href="#" class="button button-danger">Cancel Schedule</a>
        </td>
    </tr>
    <tr>
        <td>Monthly Loan Report</td>
        <td>MONTHLY</td>
        <td>2025-08-01 02:00:00</td>
        <td>2025-07-01 02:00:30</td>
        <td><span class="message success">Completed</span></td>
        <td>
            <a href="#" class="button button-secondary">Edit Schedule</a>
            <a href="#" class="button button-danger">Cancel Schedule</a>
        </td>
    </tr>
    </tbody>
</table>

<h3 style="margin-top: 40px;">Recently Generated Reports</h3>
<p class="message info">No reports generated recently. (Example data below)</p>
<table>
    <thead>
    <tr>
        <th>Report Name</th>
        <th>Generated Date/Time</th>
        <th>Download</th>
    </tr>
    </thead>
    <tbody>
    <tr>
        <td>Daily Transaction Summary (2025-07-07)</td>
        <td>2025-07-07 02:00:10</td>
        <td><a href="/reports/daily_txn_20250707.pdf" target="_blank" class="button">Download PDF</a></td>
    </tr>
    <tr>
        <td>Weekly Audit Log (Week 27)</td>
        <td>2025-07-07 03:30:00</td>
        <td><a href="/reports/weekly_audit_week27.xlsx" target="_blank" class="button">Download Excel</a></td>
    </tr>
    </tbody>
</table>





<footer>
    <p>&copy; 2025 Core Banking System. All rights reserved.</p>
</footer>
</body>
</html>
