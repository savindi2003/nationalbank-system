package lk.jiat.app.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.app.core.model.Account;
import lk.jiat.app.core.model.Transaction;
import lk.jiat.app.core.service.TransferServiceLocal;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Stateless
public class TransferServiceBean implements TransferServiceLocal {

    @PersistenceContext
    EntityManager em;

    @Override
    public String performTransfer(String sourceAcc,
                                  String targetAcc,
                                  BigDecimal amount) {

        Account from = em.find(Account.class, sourceAcc);
        Account to   = em.find(Account.class, targetAcc);

        if (from == null || to == null) throw new IllegalArgumentException("Account not found");
        if (from.getBalance().compareTo(amount) < 0) throw new IllegalStateException("Insufficient funds");

        from.setBalance(from.getBalance().subtract(amount));
        to.setBalance(to.getBalance().add(amount));

        String txId = UUID.randomUUID().toString();
        em.persist(new Transaction(txId, sourceAcc, targetAcc, amount, LocalDateTime.now()));

        return txId;
    }
}
