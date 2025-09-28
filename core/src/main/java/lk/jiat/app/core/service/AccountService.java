package lk.jiat.app.core.service;

import jakarta.ejb.Remote;
import lk.jiat.app.core.model.Account;
import lk.jiat.app.core.model.AccountAudit;
import lk.jiat.app.core.model.AccountOwner;

import java.util.List;

@Remote
public interface AccountService {
    void createAccount(Account account, AccountOwner owner);
    boolean accountNumberExists(String accountNumber);
    List<Account> getAllAccounts();
    Account findByAccountNumber(String accountNumber);
    void updateAccount(Account account);
    List<Account> searchAccounts(String keyword);
    void addAudit(AccountAudit audit);
    List<AccountAudit> getAllAudits();

}
