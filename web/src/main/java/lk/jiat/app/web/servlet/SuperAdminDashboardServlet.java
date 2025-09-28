package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.InterestRate;
import lk.jiat.app.core.model.User;
import lk.jiat.app.core.model.UserType;
import lk.jiat.app.core.service.DashboardService;

import java.io.IOException;
import java.util.List;

@WebServlet("/super_admin/superAdminDashboard")
public class SuperAdminDashboardServlet extends HttpServlet {

    @EJB
    private DashboardService dashboardService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        List<User> activeTellers = dashboardService.getActiveUsersByRole(UserType.USER_T);
        List<User> activeCs = dashboardService.getActiveUsersByRole(UserType.USER_CS);
        List<User> activeAdmin = dashboardService.getActiveUsersByRole(UserType.ADMIN);

        req.setAttribute("savingsInterest", dashboardService.getSavingsInterest());
        req.setAttribute("fixedInterest", dashboardService.getFixedInterest());
        req.setAttribute("depositCount", dashboardService.getTodayDepositCount());
        req.setAttribute("depositAmount", dashboardService.getTodayDepositAmount());
        req.setAttribute("withdrawCount", dashboardService.getTodayWithdrawCount());
        req.setAttribute("withdrawAmount", dashboardService.getTodayWithdrawAmount());
        req.setAttribute("activeAdmins", activeAdmin);
        req.setAttribute("activeTellers", activeTellers);
        req.setAttribute("activeCustomerOfficers", activeCs);

        System.out.println(activeAdmin);

        req.getRequestDispatcher("/super_admin/index.jsp").forward(req, resp);

    }
}
