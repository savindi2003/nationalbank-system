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

        /* Wrapper card style */
        .transfer-details-card {
            background-color: #fff; /* White card */
            border-radius: 8px; /* Rounded corners */
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05); /* Soft shadow */
            padding: 30px;
            max-width: 600px;
            margin: 0 auto 40px;
            text-align: left;
        }

        /* Paragraphs inside the card */
        .transfer-details-card p {
            margin: 10px 0; /* Vertical space */
            color: #333;
            text-align: left;

        }

        /* Highlighted text (b tags) */
        .transfer-details-card b {
            font-weight: bold;
            color: #222; /* Slightly darker */
        }

        /* Section headings */
        .transfer-details-card h3 {
            margin-top: 20px;
            font-size: 1.2em;
            color: #4CAF50; /* The same green from your buttons */
        }

        .transfer-details-card p:last-of-type {
            margin-bottom: 0; /* No extra margin on last p */
        }

        /* Optional: Subsection titles */
        .transfer-details-card p:first-of-type {
            margin-top: 0; /* Remove extra top margin if needed */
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
    <h1>Setup Scheduled Fund Transfer</h1>
    <p>Please fill in the details to schedule an automatic fund transfer</p>

    <% if (request.getAttribute("errorMessage") != null) { %>
    <p style="color:red; font-weight:bold;">
        <%= request.getAttribute("errorMessage") %>
    </p>
    <% } %>

    <form action="createScheduledTransfer" method="post">
        <div class="form-sections">
            <!-- Transfer Details -->
            <div class="personal-info-section">
                <h2>Transfer Details</h2>

                <div class="form-group">
                    <label for="sourceAccount">Source Account Number</label>
                    <input type="text" id="sourceAccount" name="sourceAccount" required>
                </div>

                <div class="form-group">
                    <label for="targetAccount">Target Account Number</label>
                    <input type="text" id="targetAccount" name="targetAccount" required>
                </div>

                <div class="transfer-details-card">
                    <p>Full Name : <b id="fullName">-</b></p>
                    <p>NIC : <b id="nic">-</b></p>
                    <p>Account : <b id="account">-</b></p>
                    <p>Account Type : <b id="accountType">-</b></p>

                    <h3>Current Balance : Rs. <b id="currentBalance">0.00</b></h3>

                    <hr style="margin: 30px 0; border: none; border-top: 1px solid #eee;">

                    <p><strong>Receiver's Details</strong></p>
                    <p>Full Name : <b id="fullNameR">-</b></p>
                    <p>Account : <b id="accountR">-</b></p>
                    <p>Account Type : <b id="accountTypeR">-</b></p>
                </div>


                <div class="form-group">
                    <label for="amount">Amount (LKR)</label>
                    <input type="number" id="amount" name="amount" required>
                </div>
            </div>

            <!-- Schedule Info -->
            <div class="account-info-section">
                <h2>Schedule Information</h2>

                <div class="form-group">
                    <label for="frequency">Frequency</label>
                    <select id="frequency" name="frequency" required onchange="updateFrequencyFields()">
                        <option value="">Select Frequency</option>
                        <option value="DAILY">Daily</option>
                        <option value="MONTHLY">Monthly</option>
                        <option value="YEARLY">Yearly</option>
                    </select>
                </div>

                <!-- DAILY Extra -->
                <div class="form-group extra-field" id="dailyTimeField" style="display:none;">
                    <label for="dailyTime">Time of Day</label>
                    <input type="time" id="dailyTime" name="dailyTime">
                </div>

                <!-- WEEKLY Extra -->
                <div class="form-group extra-field" id="weeklyFields" style="display:none;">
                    <label for="weeklyDay">Day of Week</label>
                    <select id="weeklyDay" name="weeklyDay">
                        <option value="">Select Day</option>
                        <option value="MONDAY">Monday</option>
                        <option value="TUESDAY">Tuesday</option>
                        <option value="WEDNESDAY">Wednesday</option>
                        <option value="THURSDAY">Thursday</option>
                        <option value="FRIDAY">Friday</option>
                        <option value="SATURDAY">Saturday</option>
                        <option value="SUNDAY">Sunday</option>
                    </select>
                    <br/>
                    <label for="weeklyTime">Time</label>
                    <input type="time" id="weeklyTime" name="weeklyTime">
                </div>

                <!-- MONTHLY Extra -->
                <div class="form-group extra-field" id="monthlyFields" style="display:none;">
                    <label for="monthlyDate">Date of Month</label>
                    <input type="number" id="monthlyDate" name="monthlyDate" min="1" max="31" placeholder="1-31">
                    <br/>
                    <label for="monthlyTime">Time</label>
                    <input type="time" id="monthlyTime" name="monthlyTime">
                </div>
                <!-- YEARLY Extra -->
                <div class="form-group extra-field" id="yearlyFields" style="display:none;">
                    <label for="yearlyMonth">Month</label>
                    <select id="yearlyMonth" name="yearlyMonth">
                        <option value="">Select Month</option>
                        <option value="1">January</option>
                        <option value="2">February</option>
                        <option value="3">March</option>
                        <option value="4">April</option>
                        <option value="5">May</option>
                        <option value="6">June</option>
                        <option value="7">July</option>
                        <option value="8">August</option>
                        <option value="9">September</option>
                        <option value="10">October</option>
                        <option value="11">November</option>
                        <option value="12">December</option>
                    </select>
                    <br/>
                    <label for="yearlyDate">Date of Month</label>
                    <input type="number" id="yearlyDate" name="yearlyDate" min="1" max="31" placeholder="1-31">
                    <br/>
                    <label for="yearlyTime">Time</label>
                    <input type="time" id="yearlyTime" name="yearlyTime">
                </div>
                <!-- COMMON FIELDS -->
                <div class="form-group">
                    <label for="startDate">Start Date</label>
                    <input type="date" id="startDate" name="startDate" required>
                </div>

                <div class="form-group">
                    <label for="endDate">End Date (Optional)</label>
                    <input type="date" id="endDate" name="endDate">
                </div>
            </div>
        </div>

        <div class="form-actions">
            <button type="button" class="cancel-button" onclick="window.history.back();">Cancel</button>
            <button type="submit" class="create-button">Create Schedule</button>
        </div>
    </form>

    <%
        if (session.getAttribute("success") != null) {
    %>
    <script>
        Swal.fire({
            icon: 'success',
            title: 'Success!',
            text: '<%= session.getAttribute("success") %>'
        });
    </script>
    <%
            session.removeAttribute("success");
        }
    %>


    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const fromAccInput = document.getElementById("sourceAccount");
            const toAccInput = document.getElementById("targetAccount"); // Fix ID typo here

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
                fetch("account-lookup1?accountNumber=" + encodeURIComponent(accNo))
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

    <script>
        function updateFrequencyFields() {
            var freq = document.getElementById('frequency').value;

            document.getElementById('dailyTimeField').style.display = 'none';
            document.getElementById('weeklyFields').style.display = 'none';
            document.getElementById('monthlyFields').style.display = 'none';
            document.getElementById('yearlyFields').style.display = 'none';

            if (freq === 'DAILY') {
                document.getElementById('dailyTimeField').style.display = 'block';
            } else if (freq === 'WEEKLY') {
                document.getElementById('weeklyFields').style.display = 'block';
            } else if (freq === 'MONTHLY') {
                document.getElementById('monthlyFields').style.display = 'block';
            }else if (freq === 'YEARLY') {
                document.getElementById('yearlyFields').style.display = 'block';
            }

        }
    </script>

</div>

<footer>
    <p>&copy; 2025 Core Banking System. All rights reserved.</p>
</footer>
</body>
</html>