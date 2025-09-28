package lk.jiat.app.core.service;

import jakarta.ejb.Local;
import lk.jiat.app.core.model.AccountType;
import lk.jiat.app.core.model.InterestRate;

@Local
public interface InterestRateBeanLocal {
    

    void updateRate(String accountType, double newRate);
    InterestRate findByAccountType(AccountType accountType);
}
