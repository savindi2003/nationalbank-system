package lk.jiat.app.core.service;

import lk.jiat.app.core.model.InterestRate;
import lk.jiat.app.core.model.User;
import lk.jiat.app.core.model.UserType;

import java.util.List;

public interface DashboardService {
    String getSavingsInterest();
    String getFixedInterest();
    long getTodayDepositCount();
    double getTodayDepositAmount();
    long getTodayWithdrawCount();
    double getTodayWithdrawAmount();
    List<User> getActiveUsersByRole(UserType role);
}
