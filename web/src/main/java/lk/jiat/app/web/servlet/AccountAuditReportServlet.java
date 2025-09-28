package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.AccountAudit;
import lk.jiat.app.core.service.AccountService;

import java.io.IOException;
import java.util.List;

@WebServlet("/super_admin/accountAuditReport")
public class AccountAuditReportServlet extends HttpServlet {

    @EJB
    private AccountService accountAuditService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<AccountAudit> audits = accountAuditService.getAllAudits();
        req.setAttribute("audits", audits);

        req.getRequestDispatcher("/super_admin/accountAuditReport.jsp").forward(req, resp);
    }
}

