package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;

import jakarta.inject.Inject;
import jakarta.json.Json;
import jakarta.json.JsonObjectBuilder;
import jakarta.persistence.NoResultException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.Account;
import lk.jiat.app.core.model.AccountOwner;
import lk.jiat.app.core.service.TransactionService;

import java.io.IOException;
import java.io.PrintWriter;


@WebServlet("/user_t/account-lookup")
public class FindAccountServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accNo = request.getParameter("accountNumber");
        System.out.println(accNo);
        response.setContentType("application/json;charset=UTF-8");

        PrintWriter out = response.getWriter();
        JsonObjectBuilder json = Json.createObjectBuilder();

        try {
            Account account = transactionService.findAccountByNumber(accNo);

            if (account == null) {
                json.add("success", false);
            } else {
                AccountOwner owner = account.getOwner();

                System.out.println(account.getAccountNumber());
                System.out.println(account.getAccountType().name());
                System.out.println(account.getBalance().toPlainString());
                System.out.println(owner.getName());
                System.out.println(owner.getNic());

                json.add("success", true)
                        .add("accountNumber", account.getName())
                        .add("accountType", account.getAccountType().name())
                        .add("balance", account.getBalance().toPlainString())
                        .add("fullName", owner.getName())
                        .add("nic", owner.getNic());
            }

        } catch (Exception e) {
            json.add("success", false);
        }

        out.print(json.build().toString());
        out.flush();
    }
}
