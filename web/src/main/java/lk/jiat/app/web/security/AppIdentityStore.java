package lk.jiat.app.web.security;

import jakarta.ejb.EJB;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.security.enterprise.credential.Credential;
import jakarta.security.enterprise.credential.UsernamePasswordCredential;
import jakarta.security.enterprise.identitystore.CredentialValidationResult;
import jakarta.security.enterprise.identitystore.IdentityStore;
import lk.jiat.app.core.model.Status;
import lk.jiat.app.core.model.User;
import lk.jiat.app.core.service.UserService;

import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

@ApplicationScoped
public class AppIdentityStore implements IdentityStore {

    @EJB
    private UserService userService;

    @Override
    public Set<ValidationType> validationTypes() {
        return Collections.singleton(ValidationType.VALIDATE);
    }

    @Override
    public CredentialValidationResult validate(Credential credential) {
        UsernamePasswordCredential login = (UsernamePasswordCredential) credential;

        User user = userService.authenticate(
                login.getCaller(),
                login.getPasswordAsString()
        );

        if(user != null && user.getStatus() == Status.ACTIVE){
            return new CredentialValidationResult(
                    user.getUsername(),
                    new HashSet<>(Collections.singleton(user.getUserType().name()))
            );
        }else{
            return CredentialValidationResult.INVALID_RESULT;
        }
    }
}

