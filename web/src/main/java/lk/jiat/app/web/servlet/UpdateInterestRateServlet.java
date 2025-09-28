package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.AccountType;
import lk.jiat.app.core.service.InterestRateBeanLocal;

import java.io.IOException;

@WebServlet("/super_admin/UpdateInterestRateServlet")
public class UpdateInterestRateServlet extends HttpServlet {
    @EJB
    private InterestRateBeanLocal interestRateBean;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse resp) throws ServletException, IOException {
//        double savingsRate = Double.parseDouble(request.getParameter("savingsRate")) / 100.0;
//        double fixedDepositRate = Double.parseDouble(request.getParameter("fixedDepositRate")) / 100.0;
//
//        interestRateBean.updateRate(String.valueOf(AccountType.SAVINGS), savingsRate);
//        interestRateBean.updateRate(String.valueOf(AccountType.FIXED_DEPOSIT), fixedDepositRate);
//
//        // Optional: show success message
//        request.getSession().setAttribute("successMessage", "Interest rates updated!");
//        resp.sendRedirect(request.getContextPath() + "/super_admin/view_interest_rates");

        try {
            double savingsRate = Double.parseDouble(request.getParameter("savingsRate")) / 100.0;
            double fixedDepositRate = Double.parseDouble(request.getParameter("fixedDepositRate")) / 100.0;

            interestRateBean.updateRate(String.valueOf(AccountType.SAVINGS), savingsRate);
            interestRateBean.updateRate(String.valueOf(AccountType.FIXED_DEPOSIT), fixedDepositRate);

            request.getSession().setAttribute("successMessage", "Interest rates updated!");
            resp.sendRedirect(request.getContextPath() + "/super_admin/view_interest_rates");

        } catch (NumberFormatException e) {
            request.getSession().setAttribute("errorMessage", "Invalid input! Please enter valid numbers.");
            resp.sendRedirect(request.getContextPath() + "/super_admin/view_interest_rates");
        }
    }

}
