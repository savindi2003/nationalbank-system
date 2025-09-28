package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.Transaction;
import lk.jiat.app.core.service.TransactionService;

import javax.naming.InitialContext;
import java.io.IOException;
import java.util.List;

@WebServlet("/user_cs/TransactionHistoryServlet")
public class TransactionHistoryServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;


    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String accountNo = request.getParameter("accountNo");
        System.out.println(accountNo);

        List<Transaction> transactions = transactionService.getTransactionsByAccountNo(accountNo);

        StringBuilder html = new StringBuilder();
        for (Transaction t : transactions) {
            html.append("<tr>")
                    .append("<td>").append(t.getReferenceNumber()).append("</td>")
                    .append("<td>").append(t.getTransactionDate()).append("</td>")
                    .append("<td>").append(t.getTransactionType()).append("</td>")
                    .append("<td>").append(t.getAmount()).append("</td>")
                    .append("<td>").append(t.getDescription()).append("</td>")
                    .append("</tr>");
        }

        response.setContentType("text/html");
        response.getWriter().write(html.toString());


    }
}

