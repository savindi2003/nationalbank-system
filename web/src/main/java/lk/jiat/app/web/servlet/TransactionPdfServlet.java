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
import lk.jiat.app.core.model.TransactionAudit;
import lk.jiat.app.core.service.TransactionService;

import java.io.IOException;
import java.io.OutputStream;
import java.util.List;

@WebServlet("/super_admin/transactionPdf")
public class TransactionPdfServlet extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/pdf");
        resp.setHeader("Content-Disposition", "attachment; filename=transaction_report.pdf");

        List<TransactionAudit> transactions = transactionService.getAllAuditRecords();

        try {
            OutputStream out = resp.getOutputStream();
            Document document = new Document();
            PdfWriter.getInstance(document, out);

            document.open();
            document.add(new Paragraph("Transaction Report"));
            document.add(new Paragraph("Generated: " + new java.util.Date().toString()));
            document.add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(8);
            table.setWidthPercentage(100);
            table.setSpacingBefore(10f);

            table.addCell("ID");
            table.addCell("Account");
            table.addCell("Type");
            table.addCell("Amount");
            table.addCell("Date");
            table.addCell("Performed By");
            table.addCell("Target Account");
            table.addCell("Description");

            for (TransactionAudit t : transactions) {
                table.addCell(String.valueOf(t.getId()));
                table.addCell(t.getAccountNumber());
                table.addCell(t.getType());
                table.addCell(String.valueOf(t.getAmount()));
                table.addCell(t.getDateTime().toString());
                table.addCell(t.getPerformedByUsername());
                table.addCell(t.getTargetAccountNumber() != null ? t.getTargetAccountNumber() : "-");
                table.addCell(t.getDescription());
            }

            document.add(table);
            document.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
