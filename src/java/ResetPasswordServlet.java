
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/resetpassword")
public class ResetPasswordServlet extends HttpServlet {
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String JDBC_USERNAME = "root";
    private static final String JDBC_PASSWORD = "dixi9113t";
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("resetpassword.jsp"); // Adjust the file name if needed.
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        // Get parameters
        String action = request.getParameter("action");
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("f_id") == null) {
            out.write("{\"status\": \"error\", \"message\": \"User not authenticated. Please log in.\"}");
            return;
        }
        int F_Id = (int) session.getAttribute("f_id");

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USERNAME, JDBC_PASSWORD)) {
            if ("verify".equals(action)) {
                // Verify current password
                if (currentPassword != null && isValidCurrentPassword(conn, F_Id, currentPassword)) {
                    out.write("{\"status\": \"success\", \"message\": \"Password verified.\"}");
                } else {
                    out.write("{\"status\": \"error\", \"message\": \"Invalid password.\"}"); // Updated message
                }
            } else if ("reset".equals(action)) {
                // Reset password
                if (newPassword != null && confirmPassword != null) {
                    if (!newPassword.equals(confirmPassword)) {
                        out.write("{\"status\": \"error\", \"message\": \"New password and confirm password do not match.\"}");
                        return;
                    }
                    if (updatePassword(conn, F_Id, newPassword)) {
                        out.write("{\"status\": \"success\", \"message\": \"Password reset successful.\"}");
                    } else {
                        out.write("{\"status\": \"error\", \"message\": \"Failed to reset password. Please try again.\"}");
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace(out);
            out.write("{\"status\": \"error\", \"message\": \"An error occurred.\"}");
        }
    }

    private boolean isValidCurrentPassword(Connection conn, int F_Id, String currentPassword) throws SQLException 
    {
        String query = "SELECT f_password FROM faculty WHERE f_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(query)) 
        {
            stmt.setInt(1, F_Id);
            try (ResultSet rs = stmt.executeQuery()) 
            {
                if (rs.next()) 
                {
                    String dbPassword = rs.getString("f_password");
                    return dbPassword != null && dbPassword.equals(currentPassword);
                }
            }
        }
        return false;
    }

    private boolean updatePassword(Connection conn, int F_Id, String newPassword) throws SQLException {
        String query = "UPDATE faculty SET f_password = ? WHERE f_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, newPassword);
            stmt.setInt(2, F_Id);
            return stmt.executeUpdate() > 0;
        }
    }
}
