package lk.jiat.app.core.service;

import jakarta.ejb.Local;

@Local
public interface DailyInterestService {
    void calculateMonthlyInterest();

}
