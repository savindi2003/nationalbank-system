package lk.jiat.app.core.report;

import com.itextpdf.text.Document;
import com.itextpdf.text.DocumentException;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;
import lk.jiat.app.core.model.Transaction;
import lk.jiat.app.core.model.TransactionAudit;

import java.io.*;
import java.time.LocalDate;
import java.util.List;


public class PDFGenerator {
    public static void createTransactionReport(List<TransactionAudit> transactions, LocalDate date) throws IOException, DocumentException {
        String folderPath = "C:/reports";
        String fileName = "transactions-" + date.toString() + ".pdf";
        File folder = new File(folderPath);


        if (!folder.exists()) {
            folder.mkdirs();
        }

        File pdfFile = new File(folder, fileName);
        FileOutputStream fos = null;
        try {
            fos = new FileOutputStream(pdfFile);
        } catch (FileNotFoundException e) {
            throw new RuntimeException(e);
        }


        Document document = new Document();
        try {
            PdfWriter.getInstance(document, fos);
        } catch (DocumentException e) {
            throw new RuntimeException(e);
        }
        document.open();
        document.add(new Paragraph("Daily Transaction Report: " + date));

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
        try {
            fos.close();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }

        System.out.println("PDF generated: " + pdfFile.getAbsolutePath());
    }

}
