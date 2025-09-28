package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.ScheduledStatus;
import lk.jiat.app.core.service.ScheduledTransferService;

import java.io.IOException;

@WebServlet("/user_cs/changeScheduledStatus")
public class ChangeScheduledStatusServlet extends HttpServlet {

    @EJB
    private ScheduledTransferService scheduledTransferBean;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Long id = Long.parseLong(req.getParameter("id"));
        String status = req.getParameter("status");

        scheduledTransferBean.changeScheduledStatus(id, ScheduledStatus.valueOf(status));

        resp.sendRedirect("scheduledTransfers");
    }
}

