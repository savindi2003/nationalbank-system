package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.enterprise.context.RequestScoped;
import jakarta.inject.Inject;
import jakarta.security.enterprise.AuthenticationStatus;
import jakarta.security.enterprise.SecurityContext;
import jakarta.security.enterprise.authentication.mechanism.http.AuthenticationParameters;
import jakarta.security.enterprise.credential.UsernamePasswordCredential;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lk.jiat.app.core.exception.LoginFailedException;
import lk.jiat.app.core.model.LoginAudit;
import lk.jiat.app.core.model.User;
import lk.jiat.app.core.model.UserType;
import lk.jiat.app.core.service.UserService;
import lk.jiat.app.core.util.Encryption;

import java.io.IOException;
import java.sql.Timestamp;

@WebServlet("/login")
public class Login extends HttpServlet {

    @EJB
    private UserService userService;

    @Inject
    private SecurityContext securityContext;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");


        UsernamePasswordCredential credential = new UsernamePasswordCredential(username, password);

        AuthenticationStatus status = securityContext.authenticate(
                request,
                response,
                AuthenticationParameters.withParams().credential(credential)
        );



        switch (status) {
            case SUCCESS:
                User user = userService.authenticate(username, password);

                    if (user != null) {
                        HttpSession session = request.getSession();
                        session.setAttribute("user", user);

                        LoginAudit audit = new LoginAudit();
                        audit.setUserId(user.getId());
                        audit.setUsername(user.getUsername());
                        audit.setLoginTime(new Timestamp(System.currentTimeMillis()));
                        audit.setIpAddress(request.getRemoteAddr());

                        userService.addAuditRecord(audit);

                        UserType userType = user.getUserType();
                        switch (userType) {
                            case SUPER_ADMIN:
                                response.sendRedirect("super_admin/superAdminDashboard");
                                break;
                            case ADMIN:
                                response.sendRedirect("admin/adminDashboard");
                                break;
                            case USER_T:
                                response.sendRedirect("user_t/dashboard");
                                break;
                            case USER_CS:
                                response.sendRedirect("user_cs/index.jsp");
                                break;
                            default:
                                response.sendRedirect("login.jsp?error=Invalid user type");
                                break;
                        }
                    }else{
//                        response.sendRedirect("login.jsp?error=User Not Found");
                        throw new LoginFailedException("User Not Found");
                    }
                break;
            case SEND_CONTINUE:
                // The authentication mechanism has handled the response.
                break;
            case SEND_FAILURE:
                //response.sendRedirect("login.jsp?error=Authentication Failed");
                throw new LoginFailedException("Authentication Failed");
            case NOT_DONE:
                //response.sendRedirect("login.jsp?error=Unknown Error");
                throw new LoginFailedException("Unknown Error");
        }

    }

}


