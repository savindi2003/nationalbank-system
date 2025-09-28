package lk.jiat.app.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.app.core.model.*;
import lk.jiat.app.core.service.DashboardService;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Stateless
public class DashboardBean implements DashboardService {
    @PersistenceContext
    EntityManager em;

    @Override
    public String getSavingsInterest() {

        InterestRate rate = em.createNamedQuery("InterestRate.findCurrentByAccountType",InterestRate.class)
                .setParameter("type", AccountType.SAVINGS)
                .setParameter("today", LocalDate.now())
                .setMaxResults(1)
                .getSingleResult();

        double percentage = rate.getRate() * 100;

        if (percentage % 1 == 0) {
            return String.format("%.0f%%", percentage);
        } else {
            return String.format("%.2f%%", percentage);
        }
    }

    @Override
    public String getFixedInterest() {
        InterestRate rate =  em.createNamedQuery("InterestRate.findCurrentByAccountType",InterestRate.class)
                .setParameter("type", AccountType.FIXED_DEPOSIT)
                .setParameter("today", LocalDate.now())
                .setMaxResults(1)
                .getSingleResult();

        double percentage = rate.getRate() * 100;

        if (percentage % 1 == 0) {
            return String.format("%.0f%%", percentage);
        } else {
            return String.format("%.2f%%", percentage);
        }
    }

    @Override
    public long getTodayDepositCount() {
        LocalDate today = LocalDate.now();
        LocalDateTime startOfToday = today.atStartOfDay();
        LocalDateTime startOfTomorrow = today.plusDays(1).atStartOfDay();

        Long result = em.createQuery(
                        "SELECT COUNT(t) FROM Transaction t " +
                                "WHERE t.transactionType = :type AND t.transactionDate >= :start AND t.transactionDate < :end",
                        Long.class)
                .setParameter("type", TransactionType.DEPOSIT)
                .setParameter("start", startOfToday)
                .setParameter("end", startOfTomorrow)
                .getSingleResult();

        return result != null ? result : 0L;
    }

    @Override
    public double getTodayDepositAmount() {
        BigDecimal result = em.createQuery(
                        "SELECT SUM(t.amount) FROM Transaction t " +
                                "WHERE t.transactionType = :type " +
                                "AND t.transactionDate >= :startOfDay " +
                                "AND t.transactionDate < :startOfNextDay",
                        BigDecimal.class
                )
                .setParameter("type", TransactionType.DEPOSIT)
                .setParameter("startOfDay", LocalDate.now().atStartOfDay())
                .setParameter("startOfNextDay", LocalDate.now().plusDays(1).atStartOfDay())
                .getSingleResult();

        return result != null ? result.doubleValue() : 0.0;
    }


    @Override
    public long getTodayWithdrawCount() {
        LocalDate today = LocalDate.now();
        LocalDateTime startOfToday = today.atStartOfDay();
        LocalDateTime startOfTomorrow = today.plusDays(1).atStartOfDay();

        Long result = em.createQuery(
                        "SELECT COUNT(t) FROM Transaction t " +
                                "WHERE t.transactionType = :type AND t.transactionDate >= :start AND t.transactionDate < :end",
                        Long.class)
                .setParameter("type", TransactionType.WITHDRAWAL)
                .setParameter("start", startOfToday)
                .setParameter("end", startOfTomorrow)
                .getSingleResult();

        return result != null ? result : 0L;
    }

    @Override
    public double getTodayWithdrawAmount() {
        BigDecimal result = em.createQuery(
                        "SELECT SUM(t.amount) FROM Transaction t " +
                                "WHERE t.transactionType = :type " +
                                "AND t.transactionDate >= :startOfDay " +
                                "AND t.transactionDate < :startOfNextDay",
                        BigDecimal.class
                )
                .setParameter("type", TransactionType.WITHDRAWAL)
                .setParameter("startOfDay", LocalDate.now().atStartOfDay())
                .setParameter("startOfNextDay", LocalDate.now().plusDays(1).atStartOfDay())
                .getSingleResult();

        return result != null ? result.doubleValue() : 0.0;
    }



    @Override
    public List<User> getActiveUsersByRole(UserType role) {
        return em.createQuery("SELECT u FROM User u WHERE u.userType = :role AND u.status = :status", User.class)
                .setParameter("role", role)  // role එක දැන් UserType object එකක්
                .setParameter("status", Status.ACTIVE)
                .getResultList();
    }
}

