package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.UserActionAudit;
import lk.jiat.app.core.service.UserService;

import java.io.IOException;
import java.util.List;

@WebServlet("/super_admin/userActionReport")
public class UserActionReportServlet extends HttpServlet {

    @EJB
    private UserService auditService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<UserActionAudit> actions = auditService.getAllActions();
        req.setAttribute("actions", actions);

        req.getRequestDispatcher("/super_admin/userActionAuditReport.jsp").forward(req, resp);
    }
}
