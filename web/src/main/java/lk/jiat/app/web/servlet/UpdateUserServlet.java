package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lk.jiat.app.core.model.User;
import lk.jiat.app.core.model.UserActionAudit;
import lk.jiat.app.core.service.UserService;

import java.io.IOException;
import java.sql.Timestamp;

@WebServlet("/admin/updateUserServlet")
public class UpdateUserServlet extends HttpServlet {

    @EJB
    private UserService userService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String contact = req.getParameter("contact");
        String userType = req.getParameter("usertype");

        try {
            userService.updateUser(id, username, email, contact, userType);
            resp.sendRedirect(req.getContextPath() + "/admin/listUsers");

            HttpSession session = req.getSession();
            User performedBy = (User) session.getAttribute("user");

            UserActionAudit action = new UserActionAudit();
            action.setPerformedBy(performedBy.getId());
            action.setPerformedByUsername(performedBy.getUsername());
            action.setTargetUserId(id);
            action.setTargetUsername(username);
            action.setActionType("EDIT");
            action.setActionTime(new Timestamp(System.currentTimeMillis()));
            action.setIpAddress(req.getRemoteAddr());

            userService.addAction(action);


        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/listUsers?error=true");
        }
    }
}
