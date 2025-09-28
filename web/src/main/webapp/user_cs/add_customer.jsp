<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Management - Core Banking System</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>

        .dashboard-header { display: flex; justify-content: space-between; align-items: center; }
        .dashboard-cards { display: flex; flex-wrap: wrap; gap: 20px; margin-top: 20px; }
        .card { background: #fff; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); padding: 20px; flex: 1; min-width: 200px; display: flex; justify-content: space-between; align-items: center; }
        .card-content h3 { margin: 0; }
        .quick-actions { margin-top: 30px; }
        .quick-actions a { margin-right: 15px; }


        .container {
            background-color: #fff;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            max-width: 1000px; /* Adjust max-width as needed */
            width: 100%;
            margin-bottom: 40px; /* Space before the footer */
        }

        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 10px;
        }

        p {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
        }

        .form-sections {
            display: flex;
            gap: 30px; /* Space between the two main sections */
            flex-wrap: wrap; /* Allow sections to wrap on smaller screens */
        }

        /* Unified styling for both personal and account info sections */
        .personal-info-section,
        .account-info-section {
            flex: 1; /* Allow sections to grow and shrink */
            min-width: 400px; /* Minimum width for each section before wrapping */
            padding: 25px;
            border-radius: 8px;
            background-color: #fff; /* Both sections are white */
            border: none; /* No solid border, relying on box-shadow */
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05); /* Subtle shadow for both */
            box-sizing: border-box; /* Include padding in width calculation */
        }

        h2 {
            color: #333; /* Dark heading color for both sections */
            margin-top: 0;
            margin-bottom: 25px;
            font-size: 1.4em;
        }

        .form-group-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group {
            flex: 1;
            margin-bottom: 20px; /* Adjust spacing for single items */
        }

        .form-group-row .form-group {
            margin-bottom: 0; /* Remove bottom margin for items within a row */
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #333; /* Dark label color for both sections */
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc; /* Light gray border for inputs themselves */
            border-radius: 5px;
            box-sizing: border-box; /* Include padding and border in the element's total width and height */
            font-size: 1em;
            color: #333; /* Dark text color for inputs */
            background-color: #fff; /* White background for inputs */
        }

        input::placeholder {
            color: #999; /* Standard placeholder color */
        }

        select {
            appearance: none; /* Remove default select arrow */
            -webkit-appearance: none;
            -moz-appearance: none;
            /* Custom dark arrow for select on white background */
            background-image: url('data:image/svg+xml;utf8,<svg fill="%23333333" height="24" viewBox="0 0 24 24" width="24" xmlns="http://www.w3.org/2000/svg"><path d="M7 10l5 5 5-5z"/><path d="M0 0h24v24H0z" fill="none"/></svg>');
            background-repeat: no-repeat;
            background-position: right 10px center;
            padding-right: 30px; /* Make space for the arrow */
        }

        input:focus,
        select:focus {
            border-color: #007bff; /* Changed focus border color to match potential nav active color */
            outline: none;
            box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.2); /* Changed focus shadow to match */
        }

        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 15px;
            margin-top: 40px;
        }

        .cancel-button,
        .create-button {
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1em;
            font-weight: bold;
            text-transform: uppercase;
            transition: background-color 0.3s ease;
        }

        .cancel-button {
            background-color: #e0e0e0;
            color: #555;
        }

        .cancel-button:hover {
            background-color: #d0d0d0;
        }

        .create-button {
            background-color: #4CAF50; /* Green color from image */
            color: white;
        }

        .create-button:hover {
            background-color: #45a049;
        }



        /* Responsive adjustments */
        @media (max-width: 900px) {
            .form-sections {
                flex-direction: column;
                gap: 20px;
            }

            .personal-info-section,
            .account-info-section {
                min-width: unset; /* Remove min-width for smaller screens */
            }

            .form-group-row {
                flex-direction: column;
                gap: 0; /* Remove gap when stacking */
            }

            .form-group-row .form-group {
                margin-bottom: 20px; /* Restore bottom margin for stacked items */
            }

            .form-group-row .form-group:last-child {
                margin-bottom: 0; /* Remove bottom margin for the last item in a row */
            }
        }

        @media (max-width: 500px) {
            .container {
                padding: 20px;
            }
            h1 {
                font-size: 1.8em;
            }
            h2 {
                font-size: 1.2em;
            }
            .form-actions {
                flex-direction: column;
                gap: 10px;
            }
            .cancel-button,
            .create-button {
                width: 100%;
            }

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
    <h1>Open New Account</h1>
    <p>Please fill in all the required information to create your new account</p>

    <!-- Display error or success message -->
    <c:if test="${not empty sessionScope.errorMessage}">
        <div style="color: red; font-weight: bold; margin-bottom: 20px;">
                ${sessionScope.errorMessage}
        </div>
    </c:if>


    <form action="CreateAccountServlet" method="post">
        <div class="form-sections">
            <div class="personal-info-section">
                <h2>Personal Information</h2>

                <div class="form-group">
                    <label for="firstName">Full Name</label>
                    <input type="text" id="firstName" name="fullName"
                           value="${sessionScope.inputFullName != null ? sessionScope.inputFullName : ''}"
                           placeholder="Enter your full name">
                </div>

                <div class="form-group">
                    <label for="nic">NIC *</label>
                    <input type="text" id="nic" name="nic"
                           value="${sessionScope.inputNIC != null ? sessionScope.inputNIC : ''}"
                           placeholder="Enter your NIC number">
                </div>

                <div class="form-group">
                    <label for="address">Address *</label>
                    <input type="text" id="address" name="address"
                           value="${sessionScope.inputAddress != null ? sessionScope.inputAddress : ''}"
                           placeholder="Enter your address">
                </div>

                <div class="form-group-row">
                    <div class="form-group">
                        <label for="contactNumber">Contact Number *</label>
                        <input type="text" id="contactNumber" name="contactNumber"
                               value="${sessionScope.inputContact != null ? sessionScope.inputContact : ''}"
                               placeholder="Enter your phone number">
                    </div>
                    <div class="form-group">
                        <label for="gender">Gender</label>
                        <select id="gender" name="gender">
                            <option value="">Select Gender</option>
                            <option value="MALE" ${sessionScope.inputGender == 'MALE' ? 'selected' : ''}>MALE</option>
                            <option value="FEMALE" ${sessionScope.inputGender == 'FEMALE' ? 'selected' : ''}>FEMALE</option>
                            <option value="OTHER" ${sessionScope.inputGender == 'OTHER' ? 'selected' : ''}>OTHER</option>
                        </select>
                    </div>
                </div>

                <div class="form-group-row">
                    <div class="form-group">
                        <label for="email">Email *</label>
                        <input type="email" id="email" name="email"
                               value="${sessionScope.inputEmail != null ? sessionScope.inputEmail : ''}"
                               placeholder="Enter your email address">
                    </div>
                    <div class="form-group">
                        <label for="birthday">Birthday *</label>
                        <input type="date" id="birthday" name="birthday"
                               value="${sessionScope.inputBirthday != null ? sessionScope.inputBirthday : ''}">
                    </div>
                </div>
            </div>

            <div class="account-info-section">
                <h2>Account Information</h2>
                <div class="form-group">
                    <label for="accountName">Account *</label>
                    <input type="text" id="accountName" name="accountName"
                           value="${sessionScope.inputAccountName != null ? sessionScope.inputAccountName : ''}"
                           placeholder="Enter account name">
                </div>
                <div class="form-group">
                    <label for="accountNumber">Account Number *</label>
                    <input type="text" id="accountNumber" name="accountNumber"
                           value="${sessionScope.inputAccountNumber != null ? sessionScope.inputAccountNumber : ''}"
                           placeholder="Enter account number">
                </div>
                <div class="form-group">
                    <label for="accountType">Account Type *</label>
                    <select id="accountType" name="accountType">
                        <option value="">Select account type</option>
                        <option value="SAVINGS" ${sessionScope.inputAccountType == 'SAVINGS' ? 'selected' : ''}>SAVINGS</option>
                        <option value="CURRENT" ${sessionScope.inputAccountType == 'CURRENT' ? 'selected' : ''}>CURRENT</option>
                        <option value="FIXED_DEPOSIT" ${sessionScope.inputAccountType == 'FIXED_DEPOSIT' ? 'selected' : ''}>FIXED_DEPOSIT</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="currency">Currency</label>
                    <input type="text" id="currency" name="currency" value="Rs. - Sri Lankan Rupee" readonly>
                </div>
                <div class="form-group">
                    <label for="initialBalance">Initial Balance</label>
                    <input type="text" id="initialBalance" name="initialBalance"
                           value="${sessionScope.inputBalance != null ? sessionScope.inputBalance : '0.00'}" >
                </div>

                <div class="form-actions">
                    <button type="reset" class="cancel-button">CANCEL</button>
                    <button type="submit" class="create-button">CREATE ACCOUNT</button>
                </div>
            </div>
        </div>
    </form>
</div>


<%
    String success = request.getParameter("success");
    String error = request.getParameter("error");
    if (success != null) {
%>
<script>
    Swal.fire({
        icon: 'success',
        title: 'Account Open Successful!',
        text: 'New Account has been created successfully.',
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
        title: 'Something went wrong',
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




<footer>
    <p>&copy; 2025 Core Banking System. All rights reserved.</p>
</footer>
<script>
    window.onload = function() {
        const randomNum = Math.floor(Math.random() * 1_000_000_000_000);
        const twelveDigit = randomNum.toString().padStart(12, '0');
        document.getElementById('accountNumber').value = twelveDigit;
    };
</script>
</body>
</html>