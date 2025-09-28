package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.FrequencyType;
import lk.jiat.app.core.model.ScheduledStatus;
import lk.jiat.app.core.model.ScheduledTransaction;
import lk.jiat.app.core.service.ScheduledTransferService;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;

@WebServlet("/user_cs/createScheduledTransfer")
public class CreateScheduledTransactionServlet extends HttpServlet {

    @EJB
    private ScheduledTransferService scheduledTransferBean;


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String sourceAccount = req.getParameter("sourceAccount");
        String targetAccount = req.getParameter("targetAccount");
        String amountStr = req.getParameter("amount");
        Double amount = Double.parseDouble(req.getParameter("amount"));

        if (sourceAccount == null || sourceAccount.isEmpty() ||
                targetAccount == null || targetAccount.isEmpty() ||
                amountStr == null || amountStr.isEmpty()) {

            req.setAttribute("errorMessage", "All fields are required!");
            req.getRequestDispatcher("/user_cs/scheduled_transfers.jsp").forward(req, resp);
            return; // 🚫 stop here
        }

        try {
            if (amount <= 0) {
                throw new NumberFormatException();
            }
        } catch (NumberFormatException e) {
            req.setAttribute("errorMessage", "Amount must be a positive number!");
            req.getRequestDispatcher("/user_cs/scheduled_transfers.jsp").forward(req, resp);
            return;
        }

        try {

            String frequency = req.getParameter("frequency");
            LocalDate startDate = LocalDate.parse(req.getParameter("startDate"));
            LocalDate endDate = null;
            if (req.getParameter("endDate") != null && !req.getParameter("endDate").isEmpty()) {
                endDate = LocalDate.parse(req.getParameter("endDate"));
            }

            LocalTime scheduledTime = null;
            String dayOfWeek = null;
            Integer dateOfMonth = null;
            Integer monthOfYear = null;

            switch (frequency) {
                case "DAILY":
                    scheduledTime = LocalTime.parse(req.getParameter("dailyTime"));
                    break;
                case "WEEKLY":
                    dayOfWeek = req.getParameter("weeklyDay");
                    scheduledTime = LocalTime.parse(req.getParameter("weeklyTime"));
                    break;
                case "MONTHLY":
                    dateOfMonth = Integer.parseInt(req.getParameter("monthlyDate"));
                    scheduledTime = LocalTime.parse(req.getParameter("monthlyTime"));
                    break;
                case "YEARLY":
                    monthOfYear = Integer.parseInt(req.getParameter("yearlyMonth"));
                    dateOfMonth = Integer.parseInt(req.getParameter("yearlyDate"));
                    scheduledTime = LocalTime.parse(req.getParameter("yearlyTime"));
                    break;
            }

            ScheduledTransaction tx = new ScheduledTransaction();
            tx.setSourceAccountId(sourceAccount);
            tx.setTargetAccountId(targetAccount);
            tx.setAmount(amount);
            tx.setFrequency(FrequencyType.valueOf(frequency));
            tx.setNextExecutionDate(startDate);
            tx.setScheduledTime(scheduledTime);
            tx.setDayOfWeek(dayOfWeek);
            tx.setDateOfMonth(dateOfMonth);
            tx.setMonthOfYear(monthOfYear);
            tx.setStatus(ScheduledStatus.ACTIVE);
            tx.setCreatedAt(LocalDate.now());
            tx.setEndDate(endDate);

            scheduledTransferBean.createScheduledTransfer(tx);

            req.getSession().setAttribute("success", "Scheduled Fund Transfer Created Successfully");
            resp.sendRedirect(req.getContextPath() + "/user_cs/scheduled_transfers.jsp");

        } catch (Exception e) {
            req.setAttribute("errorMessage", "Unexpected error: " + e.getMessage());
            req.getRequestDispatcher("/user_cs/scheduled_transfers.jsp").forward(req, resp);
        }

    }
}