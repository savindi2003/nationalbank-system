package lk.jiat.app.ejb.bean;

import jakarta.annotation.security.PermitAll;
import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import lk.jiat.app.core.exception.InvalidParameterException;
import lk.jiat.app.core.interceptor.Logging;
import lk.jiat.app.core.model.*;
import lk.jiat.app.core.service.UserService;

import java.util.List;

@Stateless
public class UserSessionBean implements UserService {

    @PersistenceContext
    private EntityManager em;


    @Override
    @PermitAll
    public User authenticate(String username, String password) {
        if (username == null || username.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            throw new InvalidParameterException("Username and password must not be empty.");
        }

        TypedQuery<User> query = em.createNamedQuery("User.authenticate", User.class);
        query.setParameter("username", username);
        query.setParameter("password", password);
        query.setParameter("status", Status.ACTIVE);

        try {
            return query.getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }


    @Override
    @Logging
    public void addUser(User user) throws Exception {
        em.persist(user);
    }

    @Override
    public List<User> findAllUsers() {
        return em.createQuery("SELECT u FROM User u", User.class).getResultList();
    }

    @Override
    @RolesAllowed({"ADMIN","SUPER_ADMIN","USER_CS"})
    @Logging
    public void updateUserStatus(Long id, Status status) {
        User user = em.find(User.class, id);
        if (user != null) {
            user.setStatus(status);
            em.merge(user);
        }
    }

    @RolesAllowed({"ADMIN","SUPER_ADMIN","USER_CS"})
    @Logging
    public void updateUser(Long id, String username, String email, String contact, String userType) {
        User user = em.find(User.class, id);
        if (user != null) {
            user.setUsername(username);
            user.setEmail(email);
            user.setContact(contact);
            user.setUserType(UserType.valueOf(userType.toUpperCase()));
            em.merge(user);
        }
    }

    @Override
    public void addAuditRecord(LoginAudit audit) {
        em.persist(audit);
    }

    @Override
    public List<LoginAudit> getAllAuditRecords() {
        return em.createQuery("SELECT l FROM LoginAudit l ORDER BY l.loginTime DESC", LoginAudit.class).getResultList();
    }

    @Override
    public void addAction(UserActionAudit action) {
        em.persist(action);
    }

    @Override
    public List<UserActionAudit> getAllActions() {
        return em.createQuery(
                "SELECT a FROM UserActionAudit a ORDER BY a.actionTime DESC",
                UserActionAudit.class
        ).getResultList();
    }

}
