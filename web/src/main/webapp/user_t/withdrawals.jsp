<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaction Management - Core Banking System</title>
    <link rel="stylesheet" href="../css/style.css">
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        .div-main {
            display: flex;
            flex-direction: row;
        }
        .div1{
            flex-grow: 1;
        }
        .div2{
            flex-grow: 1;
        }
        .dashboard-header { display: flex; justify-content: space-between; align-items: center; }
    </style>
</head>
<body>
<header>
    <div class="dashboard-header">
        <h1 style="margin-left: 10px">National Bank - Teller Dashboard</h1>
        <div>
            <p>Welcome, <b>${pageContext.request.userPrincipal.name}</b> | Branch: <b>Main Branch</b></p>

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
    <h2>Transaction Management</h2>

    <%-- Display success or error messages --%>
<%--    <% String successMessage = (String) request.getAttribute("successMessage"); %>--%>
<%--    <% String errorMessage = (String) request.getAttribute("errorMessage"); %>--%>
<%--    <% if (successMessage != null && !successMessage.isEmpty()) { %>--%>
<%--    <div class="message success"><%= successMessage %></div>--%>
<%--    <% } %>--%>
<%--    <% if (errorMessage != null && !errorMessage.isEmpty()) { %>--%>
<%--    <div class="message error"><%= errorMessage %></div>--%>
<%--    <% } %>--%>

    <h3>Process Withdrawal</h3>

    <div class="div-main">

    <div class="div1">
        <form action="cash-withdrawal" method="post">
            <input type="hidden" name="action" value="withdrawal">
            <div class="form-group">
                <label for="withdrawAccountNo">Account Number:</label>
                <input type="text" id="withdrawAccountNo" name="accountNumber" required>
            </div>
            <div class="form-group">
                <label for="withdrawAmount">Amount to Withdraw:</label>
                <input type="number" id="withdrawAmount" name="amount" min="0.01" step="0.01" required>
            </div>
            <div class="form-group">
                <input type="submit" value="Withdraw">
            </div>
        </form>

        <%
            String success = request.getParameter("success");
            String error = request.getParameter("error");
            if (success != null) {
        %>
        <script>
            Swal.fire({
                icon: 'success',
                title: 'Transaction Successful!',
                text: 'Your withdrawal has been processed successfully.',
                showConfirmButton: false,
                timer: 4000
            });
            if (window.history.replaceState) {
                const url = new URL(window.location);
                url.searchParams.delete('success');
                window.history.replaceState({}, document.title, url.pathname + url.search);
            }
        </script>
        <%
        } else if (error != null) {
        %>
        <script>
            Swal.fire({
                icon: 'error',
                title: 'Transaction Failed',
                text: '<%= error %>',
                showConfirmButton: true
            });
            if (window.history.replaceState) {
                const url = new URL(window.location);
                url.searchParams.delete('error');
                window.history.replaceState({}, document.title, url.pathname + url.search);
            }
        </script>
        <%
            }
        %>


    </div>

        <div class="div2 card">
            <div style="width: 80%;margin-left: 10%">
                <p>Full Name : <b id="fullName">-</b></p>
                <p>NIC : <b id="nic">-</b></p>
                <p>Account : <b id="account">-</b></p>
                <p>Account Type : <b id="accountType">-</b></p>
                <h3 style="margin-bottom: 20px">Current Balance : Rs. <b id="currentBalance">0.00</b></h3>
            </div>
        </div>

    </div>



</div>
<footer>
    <p>&copy; 2025 Core Banking System. All rights reserved.</p>
</footer>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        const accNoInput = document.getElementById("withdrawAccountNo");

        accNoInput.addEventListener("blur", function () {
            const accNo = accNoInput.value.trim();

            if (accNo.length > 0) {
                fetch("account-lookup?accountNumber=" + accNo)
                    .then(response => response.json())
                    .then(data => {
                        if (data.success) {
                            document.getElementById("fullName").textContent = data.fullName;
                            document.getElementById("nic").textContent = data.nic;
                            document.getElementById("account").textContent = data.accountNumber;
                            document.getElementById("accountType").textContent = data.accountType;
                            document.getElementById("currentBalance").textContent = parseFloat(data.balance).toFixed(2);
                        } else {
                            Swal.fire({
                                icon: 'error',
                                title: 'Account Not Found',
                                text: 'Please check the account number and try again.'
                            });

                            document.getElementById("fullName").textContent = "-";
                            document.getElementById("nic").textContent = "-";
                            document.getElementById("account").textContent = "-";
                            document.getElementById("accountType").textContent = "-";
                            document.getElementById("currentBalance").textContent = "0.00";
                        }
                    })
                    .catch(err => {
                        console.error("Fetch error:", err);
                        Swal.fire({
                            icon: 'error',
                            title: 'Error',
                            text: 'Something went wrong while fetching account details.'
                        });
                    });
            }
        });
    });
</script>

</body>
</html>