package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lk.jiat.app.core.mail.VerificationMail;
import lk.jiat.app.core.model.*;
import lk.jiat.app.core.provider.MailServiceProvider;
import lk.jiat.app.core.service.TransactionService;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDateTime;

@WebServlet("/user_t/cash-deposit")
public class CashDepositServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String accountNumber = req.getParameter("accountNumber");
        String amount = req.getParameter("amount");

        transactionService.deposit(accountNumber, Double.parseDouble(amount));

        Account account = transactionService.findAccountByNumber(accountNumber);

        String receiptNumber = "DEP" + System.currentTimeMillis();

        Transaction transaction = new Transaction();
        transaction.setAccount(account);
        transaction.setTransactionType(TransactionType.DEPOSIT);
        transaction.setAmount(BigDecimal.valueOf(Long.parseLong(amount)));
        transaction.setTransactionDate(LocalDateTime.now());
        transaction.setReferenceNumber(receiptNumber);
        transaction.setDescription("Cash Deposit Transaction");

        transactionService.logTransaction(transaction);

        resp.sendRedirect("deposit.jsp?success=true");

        //audit
        HttpSession session = req.getSession();
        User performedBy = (User) session.getAttribute("user");

        TransactionAudit transactionAudit = new TransactionAudit();
        transactionAudit.setAccountNumber(accountNumber);
        transactionAudit.setType("DEPOSIT");
        transactionAudit.setAmount(Double.parseDouble(amount));
        transactionAudit.setDateTime(new Timestamp(System.currentTimeMillis()));
        transactionAudit.setPerformedBy(performedBy.getId());
        transactionAudit.setPerformedByUsername(performedBy.getUsername());
        transactionAudit.setTargetAccountNumber("-");
        transactionAudit.setDescription("Cash Deposit Transaction");

        transactionService.addTransactionAudit(transactionAudit);

        //mail
        String ownerEmail = account.getOwner().getEmail();

        VerificationMail notify_mail = new VerificationMail(ownerEmail,accountNumber,amount,"DEPOSIT",receiptNumber);
        MailServiceProvider.getInstance().sendMail(notify_mail);

    }
}
