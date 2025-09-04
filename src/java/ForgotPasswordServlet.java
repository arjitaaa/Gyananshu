import java.io.IOException;
import java.sql.*;
import java.util.Properties;
import java.util.UUID;
import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/forgotpassword")
public class ForgotPasswordServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "dixi9113t";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/plain");
        String email = request.getParameter("email");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
                // Fetch faculty ID and admin details in a single query for efficiency
                String query = "SELECT f.f_id, a.a_email, a.a_password FROM faculty f, admin a WHERE f.f_email = ? LIMIT 1";
                
                try (PreparedStatement pstmt = conn.prepareStatement(query)) {
                    pstmt.setString(1, email);
                    try (ResultSet rs = pstmt.executeQuery()) {
                        if (rs.next()) {
                            int facultyId = rs.getInt("f_id");
                            String adminEmail = rs.getString("a_email");
                            String adminPassword = rs.getString("a_password"); // App password recommended

                            // Generate token and update faculty table
                            String token = UUID.randomUUID().toString();
                            String updateQuery = "UPDATE faculty SET reset_token = ?, token_expiry = NOW() + INTERVAL 1 HOUR WHERE f_id = ?";

                            try (PreparedStatement updateStmt = conn.prepareStatement(updateQuery)) {
                                updateStmt.setString(1, token);
                                updateStmt.setInt(2, facultyId);
                                updateStmt.executeUpdate();
                            }

                            // **Send response immediately (reduces processing time)**
                            response.getWriter().print("Success: A reset link has been sent to your email.");

                            // **Send email asynchronously in a new thread**
                            new Thread(() -> {
                                String resetLink = "http://localhost:8080/WebApplication1/forgotreset.html?token=" + token;
                                boolean emailSent = sendEmail(adminEmail, adminPassword, email, resetLink);

                                if (!emailSent) {
                                    System.err.println("Error: Failed to send email.");
                                }
                            }).start();

                            return;
                        }
                    }
                }
                response.getWriter().print("Error: Email not found. Please try again.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().print("Error: " + e.getMessage());
        }
    }

    private boolean sendEmail(String fromEmail, String password, String toEmail, String resetLink) {
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(props, new javax.mail.Authenticator() {
            protected javax.mail.PasswordAuthentication getPasswordAuthentication() {
                return new javax.mail.PasswordAuthentication(fromEmail, password);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("Password Reset Request");
            message.setText("Click the following link to reset your password:\n\n" + resetLink);
            Transport.send(message);
            return true;
        } catch (MessagingException e) {
            e.printStackTrace();
            return false;
        }
    }
}

