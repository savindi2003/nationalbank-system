
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add new User</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>

        .form-container {
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 350px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-top: 10px;
            margin-bottom: 5px;
            font-weight: bold;
        }

        input[type="text"],
        input[type="password"],
        input[type="email"],
        select {
            width: 100%;
            padding: 8px 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        button {
            width: 100%;
            background: #007bff;
            color: #fff;
            padding: 10px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background: #0056b3;
        }

    </style>
</head>
<body>
<nav>
    <ul>
        <li><a href="${pageContext.request.contextPath}/admin/index.jsp" class="active">Dashboard</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/add_newuser.jsp">Add New</a></li>
        <li><a href="${pageContext.request.contextPath}/admin/listUsers">User Management</a></li>
    </ul>
</nav>

<div class="form-container">
    <h2>Add New Staff Member</h2>

    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">${errorMessage}</div>
    </c:if>

    <form action="addUserServlet" method="post">
        <label for="username">Username:</label>
        <input type="text" id="username" name="username" required>

        <label for="password">Password:</label>
        <input type="password" id="password" name="password" required>

        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required>

        <label for="contact">Contact:</label>
        <input type="text" id="contact" name="contact" required>

        <label for="usertype">User Type:</label>
        <select id="usertype" name="usertype" required>
            <option value="">--Select--</option>
            <option value="ADMIN">Admin</option>
            <option value="USER_T">Bank Teller</option>
            <option value="USER_CS">Customer Officer</option>
        </select>

        <!-- Hidden STATUS -->
        <input type="hidden" name="status" value="ACTIVE">

        <button type="submit">Add User</button>
    </form>

    <% if(request.getParameter("success") != null) { %>
    <script>
        Swal.fire({
            icon: 'success',
            title: 'New member added Successful!',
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

</body>
</html>
