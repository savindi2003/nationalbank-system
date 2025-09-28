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

@WebServlet("/user_t/fund-transfer")
public class CashTransfer extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String toAccountNumber = req.getParameter("toAccountNumber");
        String fromAccountNumber = req.getParameter("fromAccountNumber");
        String amount = req.getParameter("amount");

        String dep_receiptNumber = "EFTD" + System.currentTimeMillis();
        String wit_receiptNumber = "EFTW" + System.currentTimeMillis();

        transactionService.fundTransfer(toAccountNumber,fromAccountNumber,Double.parseDouble(amount));

        Account accountTo = transactionService.findAccountByNumber(toAccountNumber);
        Account accountFrom = transactionService.findAccountByNumber(fromAccountNumber);

        Transaction transaction = new Transaction();
        transaction.setAccount(accountTo);
        transaction.setTransactionType(TransactionType.DEPOSIT);
        transaction.setAmount(BigDecimal.valueOf(Long.parseLong(amount)));
        transaction.setTransactionDate(LocalDateTime.now());
        transaction.setReferenceNumber(dep_receiptNumber);
        transaction.setDescription("Execute Fund Transfer - Receiver");
        transactionService.logTransaction(transaction);

        //email
        String toEmail = accountTo.getOwner().getEmail();
        VerificationMail deposit_mail = new VerificationMail(toEmail,toAccountNumber,amount,"DEPOSIT",dep_receiptNumber);
        MailServiceProvider.getInstance().sendMail(deposit_mail);

        Transaction transaction2 = new Transaction();
        transaction2.setAccount(accountFrom);
        transaction2.setTransactionType(TransactionType.WITHDRAWAL);
        transaction2.setAmount(BigDecimal.valueOf(Long.parseLong(amount)));
        transaction2.setTransactionDate(LocalDateTime.now());
        transaction2.setReferenceNumber(wit_receiptNumber);
        transaction2.setDescription("Execute Fund Transfer - Sender");
        transactionService.logTransaction(transaction2);

        String fromEmail = accountFrom.getOwner().getEmail();
        VerificationMail withdraw_mail = new VerificationMail(fromEmail,fromAccountNumber,amount,"WITHDRAW",wit_receiptNumber);
        MailServiceProvider.getInstance().sendMail(withdraw_mail);

        resp.sendRedirect("fund_transfer.jsp?success=true");

        //audit
        HttpSession session = req.getSession();
        User performedBy = (User) session.getAttribute("user");

        TransactionAudit transactionAudit = new TransactionAudit();
        transactionAudit.setAccountNumber(fromAccountNumber);
        transactionAudit.setType("FUND TRANSFER");
        transactionAudit.setAmount(Double.parseDouble(amount));
        transactionAudit.setDateTime(new Timestamp(System.currentTimeMillis()));
        transactionAudit.setPerformedBy(performedBy.getId());
        transactionAudit.setPerformedByUsername(performedBy.getUsername());
        transactionAudit.setTargetAccountNumber(toAccountNumber);
        transactionAudit.setDescription("Execute Fund Transfer from "+fromAccountNumber+" to "+toAccountNumber);

        transactionService.addTransactionAudit(transactionAudit);
    }
}
