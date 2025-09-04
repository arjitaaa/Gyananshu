
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;

@WebServlet("/forgotreset")
public class ForgotResetServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "dixi9113t";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/html");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String token = request.getParameter("token");

        if (password == null || confirmPassword == null || token == null || password.isEmpty() || confirmPassword.isEmpty()) {
            response.getWriter().println("<h3>All fields are required. Please try again.</h3>");
            return;
        }

        if (!password.equals(confirmPassword)) {
            response.getWriter().println("<h3>Passwords do not match. Please try again.</h3>");
            return;
        }

        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
            // Validate token
            String query = "SELECT f_id FROM faculty WHERE reset_token = ? AND token_expiry > NOW()";
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setString(1, token);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                int facultyId = rs.getInt("f_id");

                // Update password in faculty table without hashing
                String updateQuery = "UPDATE faculty SET f_password = ?, reset_token = NULL, token_expiry = NULL WHERE f_id = ?";
                PreparedStatement updateStmt = conn.prepareStatement(updateQuery);
                updateStmt.setString(1, password); // No Hashing
                updateStmt.setInt(2, facultyId);
                updateStmt.executeUpdate();

                response.getWriter().println("<h3>Password has been successfully reset. <a href='login.html'>Login</a></h3>");
            } else {
                response.getWriter().println("<h3>Invalid or expired token. Please request a new password reset.</h3>");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Database error: " + e.getMessage() + "</h3>");
        }
    }
}
