package lk.jiat.app.ejb.bean;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import lk.jiat.app.core.interceptor.Logging;
import lk.jiat.app.core.model.Account;
import lk.jiat.app.core.model.Transaction;
import lk.jiat.app.core.model.TransactionAudit;
import lk.jiat.app.core.model.TransactionType;
import lk.jiat.app.core.service.TransactionService;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

@Stateless
public class TransactionServiceBean implements TransactionService {

    @PersistenceContext
    EntityManager em;

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    @RolesAllowed({"ADMIN","SUPER_ADMIN","USER_T"})
    @Logging
    public void fundTransfer(String toAccountNumber, String fromAccountNumber, double amount) {
        Account fromAccount = findAccountByNumber(fromAccountNumber);
        Account toAccount = findAccountByNumber(toAccountNumber);

        //Here, debit + credit are committed within a single transaction.

        // Withdraw from sender
        fromAccount.setBalance(fromAccount.getBalance().subtract(BigDecimal.valueOf(amount)));
        em.merge(fromAccount);

        // Deposit to receiver
        toAccount.setBalance(toAccount.getBalance().add(BigDecimal.valueOf(amount)));
        em.merge(toAccount);
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    @RolesAllowed({"ADMIN","SUPER_ADMIN","USER_T"})
    @Logging
    public void deposit(String accountNumber, double amount) {
        Account account = findAccountByNumber(accountNumber);
        account.setBalance(account.getBalance().add(BigDecimal.valueOf(amount)));
        em.merge(account);
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    @RolesAllowed({"ADMIN","SUPER_ADMIN","USER_T"})
    @Logging
    public void withdrawals(String accountNumber, double amount) {
        Account account = findAccountByNumber(accountNumber);
        account.setBalance(account.getBalance().subtract(BigDecimal.valueOf(amount)));
        em.merge(account);
    }



    @Override
    public void logTransaction(Transaction transaction) {
        transaction.setCreatedAt(LocalDateTime.now());
        em.persist(transaction);
    }

    @Override
    public Account findAccountByNumber(String accountNumber) {
        List<Account> results = em.createNamedQuery("Account.findByAccountNumber", Account.class)
                .setParameter("accountNumber", accountNumber)
                .getResultList();
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public Long countTodayTransactions() {
        return em.createNamedQuery("Transaction.countTodayTransactions", Long.class)
                .getSingleResult();
    }


    @Override
    public Double totalDepositsToday() {
        BigDecimal result = (BigDecimal) em.createNamedQuery("Transaction.totalDepositsToday")
                .setParameter("transactionType", TransactionType.DEPOSIT)
                .getSingleResult();

        if (result == null) {
            return 0.0;
        } else {
            return result.doubleValue();
        }
    }

    @Override
    public Double totalWithdrawalsToday() {
        BigDecimal result = (BigDecimal) em.createNamedQuery("Transaction.totalWithdrawalsToday")
                .setParameter("transactionType", TransactionType.WITHDRAWAL)
                .getSingleResult();

        if (result == null) {
            return 0.0;
        } else {
            return result.doubleValue();
        }
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.SUPPORTS)
    public List<Transaction> getTransactionsByAccountNo(String accountNo) {
        return em.createNamedQuery("Transaction.findByAccountNumber", Transaction.class)
                .setParameter("accountNo", accountNo)
                .getResultList();
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRES_NEW)
    public void addTransactionAudit(TransactionAudit transactionAudit) {
        em.persist(transactionAudit);
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.SUPPORTS)
    public List<TransactionAudit> getAllAuditRecords() {
        return em.createQuery("SELECT t FROM TransactionAudit t ORDER BY t.dateTime DESC", TransactionAudit.class)
                .getResultList();
    }




}
