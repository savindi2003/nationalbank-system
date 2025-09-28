package lk.jiat.app.ejb.bean;

import jakarta.annotation.PostConstruct;
import jakarta.annotation.Resource;
import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.*;

import jakarta.inject.Inject;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lk.jiat.app.core.model.*;
import lk.jiat.app.core.service.ScheduledTransferService;
import lk.jiat.app.core.service.TransactionService;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

@Singleton
@Startup
public class ScheduledTransferBean implements ScheduledTransferService {

    @PersistenceContext
    EntityManager em;

    @Resource
    TimerService timerService;

    @Inject
    HttpServletRequest request;

    @EJB
    TransactionService transactionService;

    @Override
    @RolesAllowed({"ADMIN","SUPER_ADMIN","USER_CS"})
    public void createScheduledTransfer(ScheduledTransaction scheduled) {
        em.persist(scheduled);
        em.flush();
        createTimerForScheduledTransfer(scheduled);
    }


    private void createTimerForScheduledTransfer(ScheduledTransaction scheduled) {
        ScheduleExpression expression = new ScheduleExpression();

        LocalTime time = scheduled.getScheduledTime() != null ? scheduled.getScheduledTime() : LocalTime.of(0, 0);

        switch (scheduled.getFrequency()) {
            case DAILY:
                expression.hour(time.getHour()).minute(time.getMinute()).second(0);
                break;
            case WEEKLY:
                expression.dayOfWeek(scheduled.getDayOfWeek())
                        .hour(time.getHour()).minute(time.getMinute()).second(0);
                break;
            case MONTHLY:
                expression.dayOfMonth(scheduled.getDateOfMonth())
                        .hour(time.getHour()).minute(time.getMinute()).second(0);
                break;
            case YEARLY:
                expression.month(scheduled.getMonthOfYear())
                        .dayOfMonth(scheduled.getDateOfMonth())
                        .hour(time.getHour()).minute(time.getMinute()).second(0);
                break;
        }

        TimerConfig config = new TimerConfig();
        config.setInfo(scheduled.getId());
        config.setPersistent(true);

        timerService.createCalendarTimer(expression, config);
    }

    @Timeout
    public void executeScheduledTransfer(Timer timer) {
        Long scheduledId = (Long) timer.getInfo();
        ScheduledTransaction scheduled = em.find(ScheduledTransaction.class, scheduledId);

        if (scheduled == null) return;

        if (scheduled.getEndDate() != null && scheduled.getEndDate().isBefore(LocalDate.now())) {
            scheduled.setStatus(ScheduledStatus.FINISHED);
            em.merge(scheduled);
            return;
        }

        Account fromAccount = em.createQuery(
                "SELECT a FROM Account a WHERE a.accountNumber = :accNo",
                Account.class
        ).setParameter("accNo", scheduled.getSourceAccountId()).getSingleResult();

        Account toAccount = em.createQuery(
                "SELECT a FROM Account a WHERE a.accountNumber = :accNo",
                Account.class
        ).setParameter("accNo", scheduled.getTargetAccountId()).getSingleResult();

        if (fromAccount == null || toAccount == null) {
            System.out.println("Account(s) not found! Scheduled ID: " + scheduled.getId());
            return;
        }

        BigDecimal amount = BigDecimal.valueOf(scheduled.getAmount());

        Transaction debit = new Transaction();
        debit.setAmount(BigDecimal.valueOf(scheduled.getAmount()));
        debit.setTransactionType(lk.jiat.app.core.model.TransactionType.WITHDRAWAL);
        debit.setTransactionDate(LocalDateTime.now());
        debit.setDescription("Scheduled Fund Transfer Debit");
        debit.setAccount(fromAccount); // ✅ FIXED
        debit.setCreatedAt(LocalDateTime.now());
        debit.setReferenceNumber("DEP" + System.currentTimeMillis());
        em.persist(debit);

        Transaction credit = new Transaction();
        credit.setAmount(BigDecimal.valueOf(scheduled.getAmount()));
        credit.setTransactionType(lk.jiat.app.core.model.TransactionType.DEPOSIT);
        credit.setTransactionDate(LocalDateTime.now());
        credit.setDescription("Scheduled Fund Transfer Credit");
        credit.setAccount(toAccount); // ✅ FIXED
        credit.setCreatedAt(LocalDateTime.now());
        credit.setReferenceNumber("DEP" + System.currentTimeMillis());
        em.persist(credit);
        // Update nextExecutionDate if needed

        fromAccount.setBalance(fromAccount.getBalance().subtract(amount));
        toAccount.setBalance(toAccount.getBalance().add(amount));

        em.merge(fromAccount);
        em.merge(toAccount);

        //audit
        HttpSession session = request.getSession(false);
        if (session != null) {
            User performedBy = (User) session.getAttribute("user");

            TransactionAudit transactionAudit = new TransactionAudit();
            transactionAudit.setAccountNumber(fromAccount.getAccountNumber());
            transactionAudit.setType("SCHEDULED TRANSFER");
            transactionAudit.setAmount(scheduled.getAmount());
            transactionAudit.setDateTime(new Timestamp(System.currentTimeMillis()));
            transactionAudit.setPerformedBy(performedBy.getId());
            transactionAudit.setPerformedByUsername(performedBy.getUsername());
            transactionAudit.setTargetAccountNumber(toAccount.getAccountNumber());
            transactionAudit.setDescription("Scheduled Fund Transfer Credit from "+ fromAccount.getAccountNumber() + " to "+ toAccount.getAccountNumber());

            transactionService.addTransactionAudit(transactionAudit);
        }


    }

    @Override
    @PostConstruct
    public void reloadTimersAtStartup() {
        List<ScheduledTransaction> activeTransfers = em.createQuery(
                "SELECT s FROM ScheduledTransaction s WHERE s.status = :status",
                ScheduledTransaction.class
        ).setParameter("status", lk.jiat.app.core.model.ScheduledStatus.ACTIVE).getResultList();

        for (ScheduledTransaction s : activeTransfers) {
            createTimerForScheduledTransfer(s);
        }
    }

    @Override
    public List<ScheduledTransaction> getAllScheduledTransfers() {
        return em.createQuery("SELECT s FROM ScheduledTransaction s", ScheduledTransaction.class).getResultList();
    }

    @Override
    public void changeScheduledStatus(Long id, ScheduledStatus newStatus) {
        ScheduledTransaction tx = em.find(ScheduledTransaction.class, id);
        if (tx == null) return;

        if (tx.getStatus() == ScheduledStatus.CANCELLED || tx.getStatus() == ScheduledStatus.FINISHED) return;

        if (newStatus == ScheduledStatus.ACTIVE && tx.getStatus() == ScheduledStatus.PAUSED) {
            tx.setStatus(ScheduledStatus.ACTIVE);
        } else if (newStatus == ScheduledStatus.PAUSED && tx.getStatus() == ScheduledStatus.ACTIVE) {
            tx.setStatus(ScheduledStatus.PAUSED);
        } else if (newStatus == ScheduledStatus.CANCELLED) {
            tx.setStatus(ScheduledStatus.CANCELLED);
        }

        em.merge(tx);
    }
}
