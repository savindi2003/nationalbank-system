package lk.jiat.app.ejb.bean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.AccountType;

import java.io.IOException;

@WebServlet("/user_cs/index.jsp")
public class NewCustomerPageServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("accountNames", AccountType.values());
        request.getRequestDispatcher("/user_cs/add_customer.jsp").forward(request, response);
    }
}

