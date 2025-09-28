package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.TransactionAudit;
import lk.jiat.app.core.service.TransactionService;

import java.io.IOException;
import java.util.List;

@WebServlet("/super_admin/transactionReport")
public class TransactionReportServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<TransactionAudit> transactions = transactionService.getAllAuditRecords();
        req.setAttribute("transactions", transactions);

        req.getRequestDispatcher("/super_admin/transactionReport.jsp").forward(req, resp);
    }
}
