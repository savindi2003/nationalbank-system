package lk.jiat.app.core.service;

import jakarta.ejb.Remote;
import lk.jiat.app.core.model.Account;
import lk.jiat.app.core.model.Transaction;
import lk.jiat.app.core.model.TransactionAudit;

import java.math.BigDecimal;
import java.util.List;

@Remote
public interface TransactionService {
    void deposit(String accountNumber, double amount);

    void withdrawals(String accountNumber, double amount);

    void fundTransfer(String toAccountNumber, String fromAccountNumber, double amount);

    void logTransaction(Transaction transaction);

    Account findAccountByNumber(String accountNumber);

    Long countTodayTransactions();

    Double totalDepositsToday();

    Double totalWithdrawalsToday();
    List<Transaction> getTransactionsByAccountNo(String accountNo);

    void addTransactionAudit(TransactionAudit transactionAudit);
    List<TransactionAudit> getAllAuditRecords();


}