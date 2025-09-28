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

@WebServlet("/user_cs/SearchAccountServlet")
public class SearchAccountServlet extends HttpServlet {
    @EJB
    private AccountService accountService;

    protected void doGet(HttpServletRequest req, HttpServletResponse response) throws ServletException, IOException {
        String keyword = req.getParameter("search");
        System.out.println(keyword);

        List<Account> results;
        if(keyword == null || keyword.trim().isEmpty()) {
            results = accountService.getAllAccounts();
            System.out.println("null");
        } else {
            results = accountService.searchAccounts(keyword.trim());
            System.out.println(results.size());
        }
        req.setAttribute("accounts", results);
        req.getRequestDispatcher("/user_cs/customer_management.jsp").forward(req, response);
    }

}
