package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.ScheduledTransaction;
import lk.jiat.app.core.service.ScheduledTransferService;

import java.io.IOException;
import java.util.List;

@WebServlet("/user_cs/scheduledTransfers")
public class ScheduledTransfersServlet extends HttpServlet {

    @EJB
    private ScheduledTransferService scheduledTransferBean;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<ScheduledTransaction> transfers = scheduledTransferBean.getAllScheduledTransfers();
        req.setAttribute("transfers", transfers);
        req.getRequestDispatcher("/user_cs/scheduled_transfers_list.jsp").forward(req, resp);
    }
}

