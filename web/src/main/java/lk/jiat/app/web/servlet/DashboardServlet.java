package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.service.TransactionService;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/user_t/dashboard")
public class DashboardServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Long todayTransactionCount = transactionService.countTodayTransactions();
        Double todayDeposits = transactionService.totalDepositsToday();
        Double todayWithdrawals = transactionService.totalWithdrawalsToday();

        Double drawerBalance = todayDeposits - todayWithdrawals;


//        Double drawerBalance = todayDeposits - todayWithdrawals; // simple example
        // Double drawerBalance = 1000.00; // simple example

        request.setAttribute("todayTransactions", todayTransactionCount);
        request.setAttribute("todayDeposits", todayDeposits);
        request.setAttribute("todayWithdrawals", todayWithdrawals);
        request.setAttribute("drawerBalance", drawerBalance);

        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}
