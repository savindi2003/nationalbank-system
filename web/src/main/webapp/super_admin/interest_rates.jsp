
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
        <li><a href="${pageContext.request.contextPath}/super_admin/superAdminDashboard" class="active">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/super_admin/view_interest_rates">Interest Rate</a></li>
        <li><a href="${pageContext.request.contextPath}/super_admin/transactionReport">Audit Logs</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/system_health.jsp">System Health</a></li>
    </ul>
</nav>

<div class="container">
    <h1>Update Interest Rates</h1>

    <form action="UpdateInterestRateServlet" method="post">
        <div class="form-group">
            <label for="savingsRate">Savings Interest Rate (%):</label>
            <input type="number" step="0.01" id="savingsRate" name="savingsRate"  value="${savingsRate.rate * 100}" required>
        </div>
        <div class="form-group">
            <label for="fixedDepositRate">Fixed Deposit Interest Rate (%):</label>
            <input type="number" step="0.01" id="fixedDepositRate" name="fixedDepositRate" value="${fixedDepositRate.rate * 100}"  required>
        </div>
        <div class="form-group">
            <input type="submit" value="Update Rates">
        </div>
    </form>

</div>

<%--<c:if test="${not empty sessionScope.successMessage}">--%>
<%--    <c:set var="localSuccess" value="${sessionScope.successMessage}" />--%>
<%--    <c:remove var="successMessage" scope="session" />--%>
<%--</c:if>--%>

<%--<c:if test="${not empty localSuccess}">--%>
<%--    <script>--%>
<%--        Swal.fire({--%>
<%--            icon: 'success',--%>
<%--            title: 'Success',--%>
<%--            text: '${localSuccess}',--%>
<%--            showConfirmButton: false,--%>
<%--            timer: 2000--%>
<%--        });--%>
<%--    </script>--%>
<%--</c:if>--%>


<%
    if (session.getAttribute("successMessage") != null) {
%>
<script>
    Swal.fire({
        icon: 'success',
        title: 'Success!',
        text: '<%= session.getAttribute("successMessage") %>'
    });
</script>
<%
        session.removeAttribute("successMessage");
    }
%>

<footer>
    <p>&copy; 2025 Core Banking System. All rights reserved.</p>
</footer>

</body>
</html>
