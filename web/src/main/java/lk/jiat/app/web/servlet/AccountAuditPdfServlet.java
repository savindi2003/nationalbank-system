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
import lk.jiat.app.core.model.AccountAudit;
import lk.jiat.app.core.service.AccountService;

import java.io.IOException;
import java.io.OutputStream;
import java.util.List;

@WebServlet("/super_admin/accountAuditPdf")
public class AccountAuditPdfServlet extends HttpServlet {

    @EJB
    private AccountService accountAuditService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        resp.setContentType("application/pdf");
        resp.setHeader("Content-Disposition", "attachment; filename=account_audit_report.pdf");

        List<AccountAudit> audits = accountAuditService.getAllAudits();

        try {
            OutputStream out = resp.getOutputStream();
            Document document = new Document();
            PdfWriter.getInstance(document, out);

            document.open();
            document.add(new Paragraph("Bank Account Audit Trail"));
            document.add(new Paragraph("Generated: " + new java.util.Date().toString()));
            document.add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(5);
            table.setWidthPercentage(100);
            table.setSpacingBefore(10f);

            table.addCell("Performed By");
            table.addCell("Account Number");
            table.addCell("Action");
            table.addCell("Time");
            table.addCell("IP");

            for (AccountAudit audit : audits) {
                table.addCell(audit.getPerformedByUsername() + " (#" + audit.getPerformedBy() + ")");
                table.addCell(audit.getAccountNumber());
                table.addCell(audit.getActionType());
                table.addCell(audit.getActionTime().toString());
                table.addCell(audit.getIpAddress());
            }

            document.add(table);
            document.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
