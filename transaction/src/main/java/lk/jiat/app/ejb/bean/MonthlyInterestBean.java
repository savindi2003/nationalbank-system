package lk.jiat.app.ejb.bean;

import jakarta.ejb.Schedule;
import jakarta.ejb.Singleton;
import jakarta.ejb.Startup;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.app.core.model.*;
import lk.jiat.app.core.service.DailyInterestService;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Singleton
@Startup
public class MonthlyInterestBean implements DailyInterestService {

    @PersistenceContext
    EntityManager em;

    @Override
    @Schedule(dayOfMonth = "Last", hour = "1", minute = "0", second = "0", persistent = true)
    public void calculateMonthlyInterest() {
        System.out.println("Calculating Daily Interest...");

        processInterestForAccountType(AccountType.SAVINGS);
        processInterestForAccountType(AccountType.FIXED_DEPOSIT);
    }

    void processInterestForAccountType(AccountType type) {
        List<Account> accounts = em.createQuery(
                "SELECT a FROM Account a WHERE a.accountType = :type",
                Account.class
        ).setParameter("type", type).getResultList();

        InterestRate rate = em.createQuery(
                        "SELECT r FROM InterestRate r " +
                                "WHERE r.accountType = :type " +
                                "AND (r.effectiveTo IS NULL OR r.effectiveTo >= :today) " +
                                "AND r.effectiveFrom <= :today " +
                                "ORDER BY r.effectiveFrom DESC",
                        InterestRate.class
                ).setParameter("type", type)
                .setParameter("today", LocalDate.now())
                .setMaxResults(1)
                .getSingleResult();

        double monthlyRate = rate.getRate() / 12.0;

        for (Account acc : accounts) {
            BigDecimal interest = acc.getBalance().multiply(BigDecimal.valueOf(monthlyRate));
            acc.setBalance(acc.getBalance().add(interest));

            Transaction t = new Transaction();
            t.setAmount(interest);
            t.setTransactionType(TransactionType.DEPOSIT);
            t.setDescription("Daily Interest Credit");
            t.setAccount(acc);
            t.setReferenceNumber("DIC"+System.currentTimeMillis());
            t.setCreatedAt(LocalDateTime.now());

            em.persist(t);
            em.merge(acc);

            System.out.printf("Credited %.2f interest to Account ID %d%n", interest, acc.getId());
        }
    }
}
