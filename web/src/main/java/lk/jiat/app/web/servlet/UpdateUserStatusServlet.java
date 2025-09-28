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
import lk.jiat.app.core.service.UserService;

import java.io.IOException;
import java.sql.Timestamp;

@WebServlet("/admin/updateUserStatus")
public class UpdateUserStatusServlet extends HttpServlet {

    @EJB
    private UserService userService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long userId = Long.parseLong(req.getParameter("id"));
        String newStatus = req.getParameter("status");

        userService.updateUserStatus(userId, Status.valueOf(newStatus.toUpperCase()));

        resp.sendRedirect(req.getContextPath() + "/admin/listUsers");

        HttpSession session = req.getSession();
        User performedBy = (User) session.getAttribute("user");

        UserActionAudit action = new UserActionAudit();
        action.setPerformedBy(performedBy.getId());
        action.setPerformedByUsername(performedBy.getUsername());
        action.setTargetUserId(userId);
        action.setTargetUsername(String.valueOf(userId));
        action.setActionType("EDIT USER STATUS");
        action.setActionTime(new Timestamp(System.currentTimeMillis()));
        action.setIpAddress(req.getRemoteAddr());

        userService.addAction(action);
    }
}
