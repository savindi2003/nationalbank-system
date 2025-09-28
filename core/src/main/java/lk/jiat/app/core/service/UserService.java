package lk.jiat.app.core.service;

import jakarta.ejb.Remote;
import lk.jiat.app.core.model.LoginAudit;
import lk.jiat.app.core.model.Status;
import lk.jiat.app.core.model.User;
import lk.jiat.app.core.model.UserActionAudit;

import java.util.List;

@Remote
public interface UserService {
    User authenticate(String username, String password);
    void addUser(User user) throws Exception;
    List<User> findAllUsers();
    void updateUserStatus(Long id, Status status);
    void updateUser(Long id, String username, String email, String contact, String userType);

    void addAuditRecord(LoginAudit audit);
    List<LoginAudit> getAllAuditRecords();

    void addAction(UserActionAudit action);
    List<UserActionAudit> getAllActions();
}
