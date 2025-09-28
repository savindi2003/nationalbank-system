package lk.jiat.app.web.servlet;

import com.itextpdf.text.Document;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.jiat.app.core.model.LoginAudit;
import lk.jiat.app.core.service.UserService;


import java.io.IOException;
import java.io.OutputStream;
import java.util.List;

@WebServlet("/super_admin/loginAuditPdf")
public class LoginAuditPDFServlet extends HttpServlet {

    @EJB
    private UserService loginAuditService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        resp.setContentType("application/pdf");
        resp.setHeader("Content-Disposition", "attachment; filename=login_audit_report.pdf");

        List<LoginAudit> audits = loginAuditService.getAllAuditRecords();

        try {
            OutputStream out = resp.getOutputStream();
            Document document = new Document();
            PdfWriter.getInstance(document, out);

            document.open();

            document.add(new Paragraph("Login Audit Report"));
            document.add(new Paragraph("Generated: " + new java.util.Date().toString()));
            document.add(new Paragraph(" ")); // empty line

            PdfPTable table = new PdfPTable(4); // 4 columns
            table.setWidthPercentage(100);
            table.setSpacingBefore(10f);

            table.addCell("User ID");
            table.addCell("Username");
            table.addCell("Login Time");
            table.addCell("IP Address");

            for (LoginAudit audit : audits) {
                table.addCell(String.valueOf(audit.getUserId()));
                table.addCell(audit.getUsername());
                table.addCell(audit.getLoginTime().toString());
                table.addCell(audit.getIpAddress());
            }

            document.add(table);
            document.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }

    }
}
