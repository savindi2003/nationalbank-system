package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.AccountType;
import lk.jiat.app.core.model.InterestRate;
import lk.jiat.app.core.service.InterestRateBeanLocal;

import java.io.IOException;

@WebServlet("/super_admin/view_interest_rates")
public class GetInterestRatesServlet extends HttpServlet {

    @EJB
    private InterestRateBeanLocal interestRateBean;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        InterestRate savingsRate = interestRateBean.findByAccountType(AccountType.SAVINGS);
        InterestRate fdRate = interestRateBean.findByAccountType(AccountType.FIXED_DEPOSIT);

        System.out.println("savingsRate = "+savingsRate);
        System.out.println("fixedDepositRate = "+fdRate);

        req.setAttribute("savingsRate", savingsRate);
        req.setAttribute("fixedDepositRate", fdRate);


        req.getRequestDispatcher("/super_admin/interest_rates.jsp").forward(req, resp);
    }
}
