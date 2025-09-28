<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Users List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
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

<div class="container mt-5">
    <h2>All Users</h2>

    <table class="table table-bordered">
        <thead>
        <tr>
            <th>ID</th>
            <th>Username</th>
            <th>Email</th>
            <th>Contact</th>
            <th>User Type</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="user" items="${userlist}">
            <tr>
                <td>${user.id}</td>
                <td>${user.username}</td>
                <td>${user.email}</td>
                <td>${user.contact}</td>
                <td>${user.userType}</td>
                <td>${user.status}</td>
                <td>
                    <form action="${pageContext.request.contextPath}/admin/updateUserStatus" method="post" style="display:inline;">
                        <input type="hidden" name="id" value="${user.id}" />
                        <input type="hidden" name="status"
                               value="<c:out value='${user.status == "ACTIVE" ? "INACTIVE" : "ACTIVE"}'/>" />
                        <button type="submit"
                                class="btn ${user.status == 'ACTIVE' ? 'btn-danger' : 'btn-success'}">
                            Set ${user.status == 'ACTIVE' ? 'Inactive' : 'Active'}
                        </button>
                    </form>
                </td>

                <td>
                    <button class="btn btn-info btn-sm"
                            data-bs-toggle="modal"
                            data-bs-target="#editUserModal"
                            data-id="${user.id}"
                            data-username="${user.username}"
                            data-email="${user.email}"
                            data-contact="${user.contact}"
                            data-usertype="${user.userType}">
                        View/Edit
                    </button>
                </td>


            </tr>
        </c:forEach>
        </tbody>
    </table>

</div>

<!-- Edit Modal -->
<div class="modal fade" id="editUserModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <form action="${pageContext.request.contextPath}/admin/updateUserServlet" method="post">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Edit User</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <input type="hidden" id="modal-user-id" name="id">

                    <div class="mb-3">
                        <label class="form-label">Username</label>
                        <input type="text" class="form-control" id="modal-username" name="username" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" class="form-control" id="modal-email" name="email" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Contact</label>
                        <input type="text" class="form-control" id="modal-contact" name="contact" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">User Type</label>
                        <select class="form-select" id="modal-usertype" name="usertype" required>
                            <option value="ADMIN">Admin</option>
                            <option value="USER_T">Bank Teller</option>
                            <option value="USER_CS">Customer Officer</option>
                        </select>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="submit" class="btn btn-success">Save Changes</button>
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                </div>

            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Script to fill modal with clicked user data -->
<script>
    const editUserModal = document.getElementById('editUserModal');
    editUserModal.addEventListener('show.bs.modal', function (event) {
        const button = event.relatedTarget;

        const id = button.getAttribute('data-id');
        const username = button.getAttribute('data-username');
        const email = button.getAttribute('data-email');
        const contact = button.getAttribute('data-contact');
        const usertype = button.getAttribute('data-usertype');

        document.getElementById('modal-user-id').value = id;
        document.getElementById('modal-username').value = username;
        document.getElementById('modal-email').value = email;
        document.getElementById('modal-contact').value = contact;
        document.getElementById('modal-usertype').value = usertype;
    });
</script>

</body>
</html>

