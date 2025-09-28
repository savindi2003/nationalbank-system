package lk.jiat.app.ejb.bean;

import com.itextpdf.text.DocumentException;
import jakarta.ejb.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.jiat.app.core.interceptor.Logging;
import lk.jiat.app.core.model.Transaction;
import lk.jiat.app.core.model.TransactionAudit;
import lk.jiat.app.core.report.PDFGenerator;

import java.io.IOException;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Singleton
@Startup
public class DailyTransactionReportBean {

    @PersistenceContext
    EntityManager em;

    @Schedule(hour = "0", minute = "0", second = "1", persistent = true)
    @TransactionAttribute(TransactionAttributeType.REQUIRES_NEW)
    @Logging
    public void generateDailyTransactionReport() {
        System.out.println("Generating Daily Transaction Report...");

        LocalDateTime startOfDay = LocalDate.now().atStartOfDay();
        LocalDateTime endOfDay = startOfDay.plusDays(1);

        List<TransactionAudit> transactions = em.createQuery(
                        "SELECT t FROM TransactionAudit t WHERE t.dateTime >= :start AND t.dateTime < :end",
                        TransactionAudit.class
                ).setParameter("start", Timestamp.valueOf(startOfDay))
                .setParameter("end", Timestamp.valueOf(endOfDay))
                .getResultList();

        if (!transactions.isEmpty()) {
            try {
                PDFGenerator.createTransactionReport(transactions, LocalDate.from(startOfDay));
            } catch (IOException | DocumentException e) {
                throw new RuntimeException(e);
            }
            System.out.println("Daily Transaction Report generated for " + LocalDate.from(startOfDay));
        } else {
            System.out.println("No transactions for " + LocalDate.from(startOfDay));
        }
    }
}
