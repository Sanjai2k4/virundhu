
package com.tap.util;

import java.util.Properties;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailUtil {

    public static void sendEmail(String recipient, String subject,
                                 String messageText)
            throws MessagingException {

        // Read Gmail credentials from environment variables
        String senderEmail = System.getenv("VIRUNDHU_EMAIL");
        String appPassword = System.getenv("VIRUNDHU_EMAIL_PASSWORD");

        if (senderEmail == null || senderEmail.isBlank()
                || appPassword == null || appPassword.isBlank()) {
            throw new IllegalStateException(
                "Gmail environment variables are not configured.");
        }

        // Gmail SMTP configuration
        Properties properties = new Properties();

        properties.put("mail.smtp.host", "smtp.gmail.com");
        properties.put("mail.smtp.port", "587");
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");

        // Create authenticated mail session
        Session session = Session.getInstance(properties,
            new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(
                        senderEmail, appPassword);
                }
            });

        // Create email message
        Message message = new MimeMessage(session);

        message.setFrom(new InternetAddress(senderEmail));

        message.setRecipients(
            Message.RecipientType.TO,
            InternetAddress.parse(recipient)
        );

        message.setSubject(subject);

        message.setText(messageText);

        // Send email
        Transport.send(message);

        System.out.println("Email sent successfully to: " + recipient);
    }
}
