package lk.jiat.app.core.service;

import jakarta.ejb.Local;
import java.math.BigDecimal;

@Local
public interface TransferServiceLocal {
    String performTransfer(String sourceAcc,
                           String targetAcc,
                           BigDecimal amount);
}
