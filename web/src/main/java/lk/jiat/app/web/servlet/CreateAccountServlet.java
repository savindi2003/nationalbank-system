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
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;

@WebServlet("/user_cs/CreateAccountServlet")
public class CreateAccountServlet extends HttpServlet {

    @EJB
    private AccountService accountService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse resp) throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String nic = request.getParameter("nic");
        String address = request.getParameter("address");
        String contact = request.getParameter("contactNumber");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String birthday = request.getParameter("birthday");

        String accountNumber = request.getParameter("accountNumber");
        String accountType = request.getParameter("accountType");
        String accountName = request.getParameter("accountName");
        String balance = request.getParameter("initialBalance");

        HttpSession session = request.getSession();
        session.setAttribute("inputFullName", fullName);
        session.setAttribute("inputNIC", nic);
        session.setAttribute("inputAddress", address);
        session.setAttribute("inputContact", contact);
        session.setAttribute("inputGender", gender);
        session.setAttribute("inputEmail", email);
        session.setAttribute("inputBirthday", birthday);
        session.setAttribute("inputAccountNumber", accountNumber);
        session.setAttribute("inputAccountType", accountType);
        session.setAttribute("inputAccountName", accountName);
        session.setAttribute("inputBalance", balance);


        if (isNullOrEmpty(fullName)) {
            session.setAttribute("errorMessage", "Full Name is required!");
        } else if (isNullOrEmpty(nic)) {
            session.setAttribute("errorMessage", "National Identity Card Number is required!");
        } else if (isNullOrEmpty(address)) {
            session.setAttribute("errorMessage", "Customer's Address is required!");
        } else if (isNullOrEmpty(contact)) {
            session.setAttribute("errorMessage", "Mobile Number is required!");
        } else if (isNullOrEmpty(gender)) {
            session.setAttribute("errorMessage", "Gender is required!");
        } else if (isNullOrEmpty(email)) {
            session.setAttribute("errorMessage", "Email Address is required!");
        } else if (isNullOrEmpty(birthday)) {
            session.setAttribute("errorMessage", "Birthday is required!");
        } else if (isNullOrEmpty(accountNumber)) {
            session.setAttribute("errorMessage", "Account Number is required!");
        } else if (isNullOrEmpty(accountType)) {
            session.setAttribute("errorMessage", "Account Type is required!");
        } else if (isNullOrEmpty(accountName)) {
            session.setAttribute("errorMessage", "Account Name is required!");
        } else if (isNullOrEmpty(balance)) {
            session.setAttribute("errorMessage", "Minimum deposit value is required!");
        } else if (Double.parseDouble(balance) < 2000) {
            session.setAttribute("errorMessage", "Minimum deposit amount should be greater than 2000!");
        } else if (!accountNumber.matches("\\d{12}")) {
            session.setAttribute("errorMessage", "Invalid Account Number! It should be exactly 12 digits.");
        } else if (!contact.matches("0\\d{9}")) {
            session.setAttribute("errorMessage", "Invalid Mobile Number! Format should be 0xxxxxxxxx");
        } else if (!(nic.matches("\\d{9}[VvXx]") || nic.matches("\\d{12}"))) {
            session.setAttribute("errorMessage", "Invalid National Identity Card Number!");
        } else {
            try {
                Double initialBalance = Double.parseDouble(balance);

                AccountOwner owner = new AccountOwner();
                owner.setName(fullName);
                owner.setNic(nic);
                owner.setAddress(address);
                owner.setPhone(contact);
                owner.setGender(Gender.valueOf(gender));
                owner.setEmail(email);
                owner.setDateOfBirth(LocalDate.parse(birthday));

                Account account = new Account();
                account.setAccountNumber(accountNumber);
                account.setAccountType(AccountType.valueOf(accountType));
                account.setBalance(BigDecimal.valueOf(initialBalance));
                account.setName(accountName);
                account.setOpenedDate(LocalDate.now());

                accountService.createAccount(account, owner);

                // Success message
//                session.setAttribute("successMessage", "Account created successfully!");
                resp.sendRedirect("add_customer.jsp?success=true");
                session.removeAttribute("errorMessage");

                //Audit
                User performedBy = (User) session.getAttribute("user");

                AccountAudit audit = new AccountAudit();
                audit.setPerformedBy(performedBy.getId());
                audit.setPerformedByUsername(performedBy.getUsername());
                audit.setAccountNumber(accountNumber);
                audit.setActionType("CREATE");
                audit.setActionTime(new Timestamp(System.currentTimeMillis()));
                audit.setIpAddress(request.getRemoteAddr());

                accountService.addAudit(audit);


                // Clear preserved inputs on success
                session.removeAttribute("inputFullName");
                session.removeAttribute("inputNIC");
                session.removeAttribute("inputAddress");
                session.removeAttribute("inputContact");
                session.removeAttribute("inputGender");
                session.removeAttribute("inputEmail");
                session.removeAttribute("inputBirthday");
                session.removeAttribute("inputAccountNumber");
                session.removeAttribute("inputAccountType");
                session.removeAttribute("inputAccountName");
                session.removeAttribute("inputBalance");

//                resp.sendRedirect("add_customer.jsp");

                return;
            } catch (Exception e) {
                session.setAttribute("errorMessage", "Error creating account: " + e.getMessage());
            }
        }

        // If validation fails or exception, redirect back to form
        resp.sendRedirect("add_customer.jsp?error=true");
    }




    private boolean isNullOrEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}






