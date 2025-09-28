package lk.jiat.app.core.mail;

import jakarta.mail.Message;
import jakarta.mail.internet.InternetAddress;

import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.util.Base64;

public class VerificationMail extends Mailable{
    private String to;
    private String accountNo;
    private String amount;
    private String msg;
    private String receiptNumber;

    public VerificationMail(String to,String accountNo, String amount,String msg,String receiptNumber) {
        this.to = to;
        this.accountNo = accountNo;
        this.amount = amount;
        this.msg = msg;
        this.receiptNumber = receiptNumber;
    }

    @Override
    public void build(Message message) throws Exception {
        message.setRecipient(Message.RecipientType.TO, new InternetAddress(to));
        message.setSubject("Verification Mail");

        String maskedAccountNo = maskAccountNumber(accountNo);
        String html = "";

        if(msg.equals("DEPOSIT")){

            html = "<html>" +
                    "<body style='font-family: Arial, sans-serif; background-color: #f7f7f7; padding: 20px;'>" +
                    "<div style='max-width: 600px; margin: auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1);'>" +
                    "<h2 style='color: #007bff; border-bottom: 2px solid #007bff; padding-bottom: 10px;'>🔔 Cash Deposit Notification</h2>" +
                    "<p>Dear Customer,</p>" +
                    "<p>( "+receiptNumber+" ) Your cash deposit has been processed successfully. Here are the details:</p>" +
                    "<table style='width: 100%; border-collapse: collapse; margin-top: 20px;'>" +
                    "<tr>" +
                    "<td style='padding: 10px; border: 1px solid #ddd; background: #f0f8ff;'><strong>Account Number</strong></td>" +
                    "<td style='padding: 10px; border: 1px solid #ddd;'>" + maskedAccountNo + "</td>" +
                    "</tr>" +
                    "<tr>" +
                    "<td style='padding: 10px; border: 1px solid #ddd; background: #f0f8ff;'><strong>Amount</strong></td>" +
                    "<td style='padding: 10px; border: 1px solid #ddd;'>LKR " + amount + "</td>" +
                    "</tr>" +
                    "</table>" +
                    "<p style='margin-top: 30px;'>Thank you for banking with us.<br/>National Banking System</p>" +
                    "</div>" +
                    "</body>" +
                    "</html>";

        }else if(msg.equals("WITHDRAW")){
            html = "<html>" +
                    "<body style='font-family: Arial, sans-serif; background-color: #f7f7f7; padding: 20px;'>" +
                    "<div style='max-width: 600px; margin: auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1);'>" +
                    "<h2 style='color: #007bff; border-bottom: 2px solid #007bff; padding-bottom: 10px;'>💸 Cash Withdrawal Alert</h2>" +
                    "<p>Dear Customer,</p>" +
                    "<p>( "+receiptNumber+" ) A cash withdrawal was made from your account. Please find the details below:</p>" +
                    "<table style='width: 100%; border-collapse: collapse; margin-top: 20px;'>" +
                    "<tr>" +
                    "<td style='padding: 10px; border: 1px solid #ddd; background: #f0f8ff;'><strong>Account Number</strong></td>" +
                    "<td style='padding: 10px; border: 1px solid #ddd;'>" + maskedAccountNo + "</td>" +
                    "</tr>" +
                    "<tr>" +
                    "<td style='padding: 10px; border: 1px solid #ddd; background: #f0f8ff;'><strong>Withdrawn Amount</strong></td>" +
                    "<td style='padding: 10px; border: 1px solid #ddd;'>LKR " + amount + "</td>" +
                    "</tr>" +
                    "<tr>" +
                    "<td style='padding: 10px; border: 1px solid #ddd; background: #f0f8ff;'><strong>Date & Time</strong></td>" +
                    "<td style='padding: 10px; border: 1px solid #ddd;'>" + LocalDateTime.now() + "</td>" +
                    "</tr>" +
                    "</table>" +
                    "<p style='margin-top: 30px;'>" +
                    "<a href='#' style='display: inline-block; background: #dc3545; color: white; text-decoration: none; padding: 10px 20px; border-radius: 5px;'>Report Unauthorized Transaction</a>" +
                    "</p>" +
                    "<p style='margin-top: 30px;'>Thank you for banking with us.<br/>National Banking System</p>" +
                    "</div>" +
                    "</body>" +
                    "</html>";
        }

        
//        message.setText("Hello Dev, your verification code is " + verificationCode);
          message.setContent(html, "text/html; charset=utf-8");

    }

    public static String maskAccountNumber(String accountNumber) {
        int visibleDigits = 3;
        if (accountNumber.length() <= visibleDigits) {
            return accountNumber; // too short, just return as is
        }
        int maskLength = accountNumber.length() - visibleDigits;
        String maskedPart = "*".repeat(maskLength);
        String visiblePart = accountNumber.substring(accountNumber.length() - visibleDigits);
        return maskedPart + visiblePart;
    }

}
