package lk.jiat.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lk.jiat.app.core.model.*;
import lk.jiat.app.core.service.AccountService;

import java.io.IOException;
import java.sql.Timestamp;

@WebServlet("/user_cs/EditAccountServlet")
public class EditAccountServlet extends HttpServlet {

    @EJB
    private AccountService accountService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse resp) throws ServletException, IOException {
        String accountNumber = request.getParameter("accountNumber");

        // Owner details
        String ownerName = request.getParameter("ownerName");
        String ownerNIC = request.getParameter("ownerNIC");
        String ownerPhone = request.getParameter("ownerPhone");
        String ownerEmail = request.getParameter("ownerEmail");
        String ownerAddress = request.getParameter("ownerAddress");

        // Account status
        String accountStatus = request.getParameter("accountStatus");

        HttpSession session = request.getSession();

        try {
            // Load existing account (implement this method in AccountService)
            Account account = accountService.findByAccountNumber(accountNumber);


            if (account == null) {
                session.setAttribute("errorMessage", "Account not found.");
                resp.sendRedirect("customer_management.jsp");
                return;
            }

            // Update AccountOwner details
            AccountOwner owner = account.getOwner();
            owner.setName(ownerName);
            owner.setNic(ownerNIC);
            owner.setPhone(ownerPhone);
            owner.setEmail(ownerEmail);
            owner.setAddress(ownerAddress);

            // Update account status
            account.setStatus(Status.valueOf(accountStatus));

            // Save updated account and owner
            accountService.updateAccount(account);

            session.setAttribute("successMessage", "Account updated successfully!");
            resp.sendRedirect("CustomerManagementServlet");

            //edit
            User performedBy = (User) session.getAttribute("user");

            AccountAudit audit = new AccountAudit();
            audit.setPerformedBy(performedBy.getId());
            audit.setPerformedByUsername(performedBy.getUsername());
            audit.setAccountNumber(accountNumber);
            audit.setActionType("EDIT");
            audit.setActionTime(new Timestamp(System.currentTimeMillis()));
            audit.setIpAddress(request.getRemoteAddr());

            accountService.addAudit(audit);

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMessage", "Error updating account: " + e.getMessage());
            resp.sendRedirect("customer_management.jsp");
        }
    }
}
