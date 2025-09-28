package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.Account;
import lk.jiat.app.core.service.AccountService;

import java.io.IOException;
import java.util.List;

@WebServlet("/user_cs/CustomerManagementServlet")
public class AccountListServlet extends HttpServlet {
    @EJB
    private AccountService accountService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Account> accounts = accountService.getAllAccounts();
//        for (Account a : accounts) {
//            System.out.println(a.getAccountNumber() + " -> " + a.getOwner());
//        }
        request.setAttribute("accounts", accounts);
        request.getRequestDispatcher("/user_cs/customer_management.jsp").forward(request, response);
    }
}
