package lk.jiat.app.ejb.bean;

import jakarta.annotation.security.PermitAll;
import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import lk.jiat.app.core.interceptor.Logging;
import lk.jiat.app.core.model.Account;
import lk.jiat.app.core.model.AccountAudit;
import lk.jiat.app.core.model.AccountOwner;
import lk.jiat.app.core.service.AccountService;

import java.util.List;

@Stateless
public class AccountServiceBean implements AccountService {

    @PersistenceContext
    EntityManager em;

    @Override
    @RolesAllowed({"ADMIN","SUPER_ADMIN","USER_CS"})
    @Logging
    public void createAccount(Account account, AccountOwner owner) {
        if (accountNumberExists(account.getAccountNumber())) {
            throw new IllegalArgumentException("Account Number already exists!");
        }
        em.persist(owner);
        em.flush();

        account.setOwner(owner);
        em.persist(account);
        System.out.println("New Account Created: " + account.getAccountNumber());
    }

    @Override
    @PermitAll
    public boolean accountNumberExists(String accountNumber) {
        Long count = em.createNamedQuery("Account.findByAccountNumber", Account.class)
                .setParameter("accountNumber", accountNumber)
                .getResultList()
                .stream().count();

        return count > 0;
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.NOT_SUPPORTED)
    public List<Account> getAllAccounts() {
        return em.createNamedQuery("Account.findAll", Account.class).getResultList();
    }

    @Override
    public Account findByAccountNumber(String accountNumber) {
        TypedQuery<Account> query = em.createNamedQuery("Account.findByAccountNumber", Account.class);
        query.setParameter("accountNumber", accountNumber);
        try {
            return query.getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }

    @Override
    @RolesAllowed({"ADMIN","SUPER_ADMIN","USER_CS"})
    @Logging
    public void updateAccount(Account account) {
        em.merge(account);
    }

    @Override
    public List<Account> searchAccounts(String keyword) {
        return em.createNamedQuery("Account.searchByOwnerNameOrAccountNumber", Account.class)
                .setParameter("keyword", keyword)
                .getResultList();
    }

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRES_NEW)
    @RolesAllowed({"ADMIN","SUPER_ADMIN"})
    public void addAudit(AccountAudit audit) {
        em.persist(audit);
    }

    @Override
    @RolesAllowed({"ADMIN","SUPER_ADMIN"})
    public List<AccountAudit> getAllAudits() {
        return em.createQuery("SELECT a FROM AccountAudit a ORDER BY a.actionTime DESC", AccountAudit.class)
                .getResultList();
    }
}
