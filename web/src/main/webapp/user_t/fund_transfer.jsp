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

    <h3>Initiate Fund Transfer</h3>

    <div class="div-main">

    <div class="div1">
        <form action="fund-transfer" method="post">
            <input type="hidden" name="action" value="transfer">
            <div class="form-group">
                <label for="fromAccountNo">From Account Number:</label>
                <input type="text" id="fromAccountNo" name="fromAccountNumber" required>
            </div>
            <div class="form-group">
                <label for="toAccountNo">To Account Number:</label>
                <input type="text" id="toAccountNo" name="toAccountNumber" required>
            </div>
            <div class="form-group">
                <label for="transferAmount">Amount:</label>
                <input type="number" id="transferAmount" name="amount" min="0.01" step="0.01" required>
            </div>
            <div class="form-group">
                <input type="submit" value="Transfer">
            </div>
        </form>
        <% if(request.getParameter("success") != null) { %>
        <script>
            Swal.fire({
                icon: 'success',
                title: 'Transaction Successful!',
                text: 'Your transaction has been processed successfully.',
                showConfirmButton: false,
                timer: 4000
            });
            if (window.history.replaceState) {
                const url = new URL(window.location);
                url.searchParams.delete('success');
                window.history.replaceState({}, document.title, url.pathname + url.search);
            }
        </script>
        <% } %>
    </div>

        <div class="div2 card">
            <div style="width: 80%;margin-left: 10%">
                <p>Full Name : <b id="fullName">-</b></p>
                <p>NIC : <b id="nic">-</b></p>
                <p>Account : <b id="account">-</b></p>
                <p>Account Type : <b id="accountType">-</b></p>
                <h3 style="margin-bottom: 20px">Current Balance : Rs. <b id="currentBalance">0.00</b></h3>
                <br/>
                <p>Receiver's Detials</p>
                <p>Full Name : <b id="fullNameR">-</b></p>
                <p>Account : <b id="accountR">-</b></p>
                <p>Account Type : <b id="accountTypeR">-</b></p>
            </div>
        </div>

    </div>



</div>
<footer>
    <p>&copy; 2025 Core Banking System. All rights reserved.</p>
</footer>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        const fromAccInput = document.getElementById("fromAccountNo");
        const toAccInput = document.getElementById("toAccountNo"); // Fix ID typo here

        if (fromAccInput) {
            fromAccInput.addEventListener("blur", function () {
                const accNo = fromAccInput.value.trim();
                if (accNo.length > 0) {
                    fetchAccountDetails(accNo, false);
                }
            });
        }

        if (toAccInput) {
            toAccInput.addEventListener("blur", function () {
                const accNo = toAccInput.value.trim();
                if (accNo.length > 0) {
                    fetchAccountDetails(accNo, true);
                }
            });
        }

        function fetchAccountDetails(accNo, isReceiver) {
            fetch("account-lookup?accountNumber=" + encodeURIComponent(accNo))
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        if (isReceiver) {
                            document.getElementById("fullNameR").textContent = data.fullName;
                            document.getElementById("accountR").textContent = data.accountNumber;
                            document.getElementById("accountTypeR").textContent = data.accountType;
                        } else {
                            document.getElementById("fullName").textContent = data.fullName;
                            document.getElementById("nic").textContent = data.nic;
                            document.getElementById("account").textContent = data.accountNumber;
                            document.getElementById("accountType").textContent = data.accountType;
                            document.getElementById("currentBalance").textContent = parseFloat(data.balance).toFixed(2);
                        }
                    } else {
                        Swal.fire({
                            icon: 'error',
                            title: 'Account Not Found',
                            text: 'Please check the account number and try again.'
                        });

                        if (isReceiver) {
                            document.getElementById("fullNameR").textContent = "-";
                            document.getElementById("accountR").textContent = "-";
                            document.getElementById("accountTypeR").textContent = "-";
                        } else {
                            document.getElementById("fullName").textContent = "-";
                            document.getElementById("nic").textContent = "-";
                            document.getElementById("account").textContent = "-";
                            document.getElementById("accountType").textContent = "-";
                            document.getElementById("currentBalance").textContent = "0.00";
                        }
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
</script>


</body>
</html>