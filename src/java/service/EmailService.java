package service;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import java.util.Properties;

public class EmailService {

    private final String username = "moviezonevn@gmail.com"; // Email của bạn
    private final String password = "unez nxbo bhoz wxej";   // App Password của bạn

    private Session getSession() {
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.ssl.protocols", "TLSv1.2");
        props.put("mail.smtp.ssl.trust", "smtp.gmail.com");

        return Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(username, password);
            }
        });
    }

    public boolean sendEmail(String to, String subject, String content) {
        try {
            System.out.println("Starting email send to: " + to);
            Message message = new MimeMessage(getSession());
            message.setFrom(new InternetAddress(username, "MovieZone Service"));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
            message.setSubject(subject);
            message.setContent(content, "text/html; charset=UTF-8");

            Transport.send(message);
            System.out.println("Email sent successfully!");
            return true;
        } catch (Exception e) {
            System.err.println("FAILED to send email: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public void sendVerificationEmail(String to, String username, String verifyLink) {
        String content = "<h2>Chào mừng " + username + " đến với MovieZone!</h2>"
                + "<p>Cảm ơn bạn đã đăng ký tài khoản. Vui lòng nhấn vào link bên dưới để xác thực tài khoản của bạn:</p>"
                + "<a href='" + verifyLink + "' style='display:inline-block; padding:10px 20px; background:#f5c518; color:#000; text-decoration:none; border-radius:5px; font-weight:bold;'>Xác Thực Ngay</a>"
                + "<p>Nếu bạn không thực hiện yêu cầu này, vui lòng bỏ qua email này.</p>";
        sendEmail(to, "Xác thực tài khoản MovieZone", content);
    }

    public void sendOTPEmail(String to, String otpCode) {
        String content = "<h2>Mã xác thực OTP của bạn</h2>"
                + "<p>Bạn đang thực hiện đăng nhập vào MovieZone. Mã OTP của bạn là:</p>"
                + "<h1 style='color:#f5c518; font-size:32px; letter-spacing:5px;'>" + otpCode + "</h1>"
                + "<p>Mã này có hiệu lực trong vòng 5 phút. Vui lòng không chia sẻ mã này cho bất kỳ ai.</p>";
        sendEmail(to, "Mã xác thực OTP - MovieZone", content);
    }
}
