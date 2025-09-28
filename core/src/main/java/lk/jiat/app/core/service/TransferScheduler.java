package lk.jiat.app.core.service;

import jakarta.ejb.Remote;
import lk.jiat.app.core.model.ScheduledTransaction;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalTime;

@Remote
public interface TransferScheduler {
    void scheduleFundTransfer(
            String sourceAccount,
            String targetAccount,
            BigDecimal amount,
            String frequency,
            LocalDate startDate,
            LocalDate endDate,
            LocalTime timeOfDay,
            String dayOfWeek,
            Integer dayOfMonth,
            Integer monthOfYear
    );
    void createTimer(ScheduledTransaction st);
}
