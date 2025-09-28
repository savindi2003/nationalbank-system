<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Management - Core Banking System</title>
    <link rel="stylesheet" href="../css/style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>


    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f8f9fa;
            margin: 0;

        }

        .container {
            max-width: 90%;
            margin: auto;
            background: white;
            padding: 20px 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-top: 20px;
        }

        h1 {
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .top-bar input {
            width: 60%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
        }

        .add-btn {
            background-color: #28a745;
            color: white;
            padding: 10px 16px;
            border: none;
            border-radius: 8px;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .add-btn:hover {
            background-color: #218838;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        th, td {
            padding: 14px 12px;
            border-bottom: 1px solid #ddd;
            font-size: 14px;
        }

        th {
            text-transform: uppercase;
            color: #6c757d;
            font-weight: 600;
        }

        .status {
            padding: 4px 10px;
            border-radius: 12px;
            font-weight: 500;
            font-size: 13px;
        }

        .status.active {
            background-color: #d4edda;
            color: #155724;
        }

        .status.inactive {
            background-color: #f8d7da;
            color: #721c24;
        }

        a {
            margin-right: 10px;
            text-decoration: none;
            font-weight: 500;
        }

        a[href*="View"] {
            color: #007bff;
        }

        a[href*="Edit"] {
            color: #6610f2;
        }

        a.delete {
            color: #dc3545;
        }

    </style>
</head>
<body>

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
    <h1>Customer Account Management</h1>

    <div class="top-bar">
<%--        <input type="text" placeholder="Search by name, ID, or account...">--%>

    <form action="SearchAccountServlet" method="get" style="display: flex; width: 70%; gap: 10px;">
        <input type="text" name="search" placeholder="Search by name, ID, or account..." style="flex: 1;">
        <button type="submit" class="add-btn">Search</button>
    </form>


        <button class="add-btn" onclick="window.location.href='add_customer.jsp'">Add New Customer</button>
    </div>

    <table>
        <thead>
        <tr>
            <th>ACC NO</th>
            <th>ACCOUNT</th>
            <th>NAME</th>
            <th>NIC</th>
            <th>ACCOUNT TYPE</th>
            <th>BALANCE</th>
            <th>STATUS</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="acc" items="${accounts}">
            <tr>
                <td>${acc.accountNumber}</td>
                <td>${acc.name}</td>
                <td>${acc.owner.name}</td>
                <td>${acc.owner.nic}</td>
                <td>${acc.accountType}</td>
                <td>${acc.balance}</td>
                <td>
                    <span class="status ${acc.status == 'ACTIVE' ? 'active' : 'inactive'}">
                            ${acc.status}
                    </span>
                </td>
                <td>
                    <a href="#" data-bs-toggle="modal"
                       data-bs-target="#transactionModal" data-account-number="${acc.accountNumber}">View</a>

                    <a href="#" data-bs-toggle="modal"
                       data-bs-target="#editAccountModal"
                       data-account-number="${acc.accountNumber}"
                       data-owner-name="${acc.owner.name}"
                       data-owner-nic="${acc.owner.nic}"
                       data-owner-phone="${acc.owner.phone}"
                       data-owner-email="${acc.owner.email}"
                       data-owner-address="${acc.owner.address}"
                       data-account-status="${acc.status}">Edit</a>
                </td>
            </tr>
        </c:forEach>


        </tbody>
    </table>
</div>


<%--<!-- Transaction History Modal -->--%>
<%--<div class="modal fade" id="transactionModal" tabindex="-1" aria-labelledby="transactionModalLabel" aria-hidden="true">--%>
<%--    <div class="modal-dialog modal-lg">--%>
<%--        <div class="modal-content">--%>
<%--            <div class="modal-header">--%>
<%--                <h5 class="modal-title" id="transactionModalLabel">Transaction History</h5>--%>
<%--                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>--%>
<%--            </div>--%>
<%--            <div class="modal-body">--%>
<%--                <table class="table">--%>
<%--                    <thead>--%>
<%--                    <tr>--%>
<%--                        <th>Transaction ID</th>--%>
<%--                        <th>Date</th>--%>
<%--                        <th>Type</th>--%>
<%--                        <th>Amount</th>--%>
<%--                        <th>Description</th>--%>
<%--                    </tr>--%>
<%--                    </thead>--%>
<%--                    <tbody id="transactionTableBody">--%>
<%--                    <!-- Transactions will be loaded here -->--%>
<%--                    </tbody>--%>
<%--                </table>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--</div>--%>


<div class="modal fade" id="transactionModal" tabindex="-1" aria-labelledby="editAccountModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">--%>
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title" id="transactionModalLabel">Transaction History</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <table class="table">
                                <thead>
                                <tr>
                                    <th>Transaction ID</th>
                                    <th>Date</th>
                                    <th>Type</th>
                                    <th>Amount</th>
                                    <th>Description</th>
                                </tr>
                                </thead>
                                <tbody id="transactionTableBody">
                                <!-- Transactions will be loaded here -->
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
    </div>




<!-- Edit Modal -->
<div class="modal fade" id="editAccountModal" tabindex="-1" aria-labelledby="editAccountModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <form id="editAccountForm" action="EditAccountServlet" method="post" class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="editAccountModalLabel">Edit Account</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <input type="hidden" name="accountNumber" id="modalAccountNumber">

                <div class="mb-3">
                    <label for="modalOwnerName" class="form-label">Name</label>
                    <input type="text" class="form-control" id="modalOwnerName" name="ownerName" required>
                </div>

                <div class="mb-3">
                    <label for="modalOwnerNIC" class="form-label">NIC</label>
                    <input type="text" class="form-control" id="modalOwnerNIC" name="ownerNIC" required>
                </div>

                <div class="mb-3">
                    <label for="modalOwnerPhone" class="form-label">Phone Number</label>
                    <input type="text" class="form-control" id="modalOwnerPhone" name="ownerPhone" required>
                </div>

                <div class="mb-3">
                    <label for="modalOwnerEmail" class="form-label">Email</label>
                    <input type="email" class="form-control" id="modalOwnerEmail" name="ownerEmail" required>
                </div>

                <div class="mb-3">
                    <label for="modalOwnerAddress" class="form-label">Address</label>
                    <input type="text" class="form-control" id="modalOwnerAddress" name="ownerAddress" required>
                </div>

                <div class="mb-3">
                    <label for="modalAccountStatus" class="form-label">Account Status</label>
                    <select class="form-select" id="modalAccountStatus" name="accountStatus" required>
                        <option value="ACTIVE">Active</option>
                        <option value="INACTIVE">Inactive</option>
                    </select>
                </div>

            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                <button type="submit" class="btn btn-primary">Save changes</button>
            </div>
        </form>
    </div>
</div>

<script>
    var transactionModal = document.getElementById('transactionModal');

    transactionModal.addEventListener('show.bs.modal', function (event) {
        var button = event.relatedTarget;
        var accountNo = button.getAttribute('data-account-number');

        $.ajax({
            url: 'TransactionHistoryServlet',
            method: 'GET',
            data: { accountNo: accountNo },
            success: function(data) {
                $('#transactionTableBody').html(data);
            },
            error: function() {
                $('#transactionTableBody').html('<tr><td colspan="5">Error loading transactions.</td></tr>');
            }
        });
    });
</script>


<script>
    const editModal = document.getElementById('editAccountModal');
    editModal.addEventListener('show.bs.modal', event => {
        // Button that triggered the modal
        const button = event.relatedTarget;

        // Extract info from data-* attributes
        const accountNumber = button.getAttribute('data-account-number');
        const ownerName = button.getAttribute('data-owner-name');
        const ownerNIC = button.getAttribute('data-owner-nic');
        const ownerPhone = button.getAttribute('data-owner-phone');
        const ownerEmail = button.getAttribute('data-owner-email');
        const ownerAddress = button.getAttribute('data-owner-address');
        const accountStatus = button.getAttribute('data-account-status');

        // Update modal input values
        editModal.querySelector('#modalAccountNumber').value = accountNumber;
        editModal.querySelector('#modalOwnerName').value = ownerName;
        editModal.querySelector('#modalOwnerNIC').value = ownerNIC;
        editModal.querySelector('#modalOwnerPhone').value = ownerPhone;
        editModal.querySelector('#modalOwnerEmail').value = ownerEmail;
        editModal.querySelector('#modalOwnerAddress').value = ownerAddress;
        editModal.querySelector('#modalAccountStatus').value = accountStatus;
    });
</script>




<footer>
    <p>&copy; 2025 Core Banking System. All rights reserved.</p>
</footer>
</body>
</html>