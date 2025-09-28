package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lk.jiat.app.core.model.Status;
import lk.jiat.app.core.model.User;
import lk.jiat.app.core.model.UserActionAudit;
import lk.jiat.app.core.model.UserType;
import lk.jiat.app.core.service.UserService;
import lk.jiat.app.core.util.Encryption;

import java.io.IOException;
import java.sql.Timestamp;

@WebServlet("/admin/addUserServlet")
public class AddUserServlet extends HttpServlet {

    @EJB
    private UserService userService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse resp) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String userTypeParam = request.getParameter("usertype");
        String statusParam = request.getParameter("status");


        String errorMessage = null;

        if (username == null || username.trim().isEmpty()) {
            errorMessage = "Username is required!";
        } else if (password == null || password.trim().isEmpty()) {
            errorMessage = "Password is required!";
        } else if (email == null || email.trim().isEmpty()) {
            errorMessage = "Email is required!";
        } else if (contact == null || contact.trim().isEmpty()) {
            errorMessage = "Contact is required!";
        } else if (userTypeParam == null || userTypeParam.trim().isEmpty()) {
            errorMessage = "User type must be selected!";
        }

        if (errorMessage != null) {
            // Validation failed - send back to JSP with error
            request.setAttribute("errorMessage", errorMessage);
            request.getRequestDispatcher("/admin/add_newuser.jsp").forward(request, resp);
            return;
        }

        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setEmail(email);
        user.setContact(contact);
        user.setStatus(Status.valueOf(statusParam.toUpperCase()));
        user.setUserType(UserType.valueOf(userTypeParam.toUpperCase()));

        try {
            userService.addUser(user);
            // Success - redirect with success flag
            resp.sendRedirect(request.getContextPath() + "/admin/add_newuser.jsp?success=true");

            //auit
            HttpSession session = request.getSession();
            User performedBy = (User) session.getAttribute("user");

            UserActionAudit action = new UserActionAudit();
            action.setPerformedBy(performedBy.getId());
            action.setPerformedByUsername(performedBy.getUsername());
            action.setTargetUserId(user.getId());
            action.setTargetUsername(user.getUsername());
            action.setActionType("CREATE");
            action.setActionTime(new Timestamp(System.currentTimeMillis()));
            action.setIpAddress(request.getRemoteAddr());

            userService.addAction(action);


        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while adding the user.");
            request.getRequestDispatcher("/admin/add_newuser.jsp").forward(request, resp);
        }

    }
}
