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
import lk.jiat.app.core.model.UserActionAudit;
import lk.jiat.app.core.service.UserService;

import java.io.IOException;
import java.io.OutputStream;
import java.util.List;

@WebServlet("/super_admin/userActionPdf")
public class UserActionPDFServlet extends HttpServlet {

    @EJB
    private UserService userActionAuditService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/pdf");
        resp.setHeader("Content-Disposition", "attachment; filename=user_action_report.pdf");

        List<UserActionAudit> actions = userActionAuditService.getAllActions();

        try {
            OutputStream out = resp.getOutputStream();
            Document document = new Document();
            PdfWriter.getInstance(document, out);

            document.open();

            document.add(new Paragraph("User Action Report"));
            document.add(new Paragraph("Generated: " + new java.util.Date().toString()));
            document.add(new Paragraph(" "));

            PdfPTable table = new PdfPTable(5); // 5 columns
            table.setWidthPercentage(100);
            table.setSpacingBefore(10f);

            table.addCell("Performed By");
            table.addCell("Target User");
            table.addCell("Action");
            table.addCell("Time");
            table.addCell("IP");

            for (UserActionAudit action : actions) {
                table.addCell(action.getPerformedByUsername() + " (#" + action.getPerformedBy() + ")");
                table.addCell(action.getTargetUsername() + " (#" + action.getTargetUserId() + ")");
                table.addCell(action.getActionType());
                table.addCell(action.getActionTime().toString());
                table.addCell(action.getIpAddress());
            }

            document.add(table);
            document.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
