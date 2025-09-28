package lk.jiat.app.ejb.bean;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.app.core.interceptor.Logging;
import lk.jiat.app.core.model.Account;
import lk.jiat.app.core.model.AccountType;
import lk.jiat.app.core.model.InterestRate;
import lk.jiat.app.core.service.InterestRateBeanLocal;

import java.time.LocalDate;

@Stateless
public class InterestRateBean implements InterestRateBeanLocal {
    @PersistenceContext
    EntityManager em;


    @Override
    @RolesAllowed("SUPER_ADMIN")
    @Logging
    public void updateRate(String accountType, double newRate) {
        InterestRate currentRate = findByAccountType(AccountType.valueOf(accountType));
        LocalDate today = LocalDate.now();

        if (currentRate != null) {
            currentRate.setEffectiveTo(today);
            em.merge(currentRate);
        }

        InterestRate newInterestRate = new InterestRate();
        newInterestRate.setAccountType(AccountType.valueOf(accountType));
        newInterestRate.setRate(newRate); // decimal e.g. 0.1 for 10%
        newInterestRate.setEffectiveFrom(today);
        newInterestRate.setEffectiveTo(null);

        em.persist(newInterestRate);
    }

    @Override
    public InterestRate findByAccountType(AccountType accountType) {
        return em.createNamedQuery("InterestRate.findCurrentByAccountType",InterestRate.class)
                .setParameter("type", accountType)
                .setParameter("today", LocalDate.now())
                .setMaxResults(1)
                .getSingleResult();

    }
}
