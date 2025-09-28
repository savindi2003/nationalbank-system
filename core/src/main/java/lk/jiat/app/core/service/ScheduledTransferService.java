package lk.jiat.app.core.service;

import lk.jiat.app.core.model.ScheduledStatus;
import lk.jiat.app.core.model.ScheduledTransaction;

import jakarta.ejb.Local;

import java.util.List;

@Local
public interface ScheduledTransferService {

    void createScheduledTransfer(ScheduledTransaction scheduled);

    void reloadTimersAtStartup();
    List<ScheduledTransaction> getAllScheduledTransfers();
    void changeScheduledStatus(Long id, ScheduledStatus newStatus);



}
