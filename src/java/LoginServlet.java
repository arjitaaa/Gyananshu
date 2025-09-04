
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "dixi9113t";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.sendRedirect("login.html"); // Redirect to login page
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            String email = request.getParameter("email");
            String password = request.getParameter("password");

            if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
                out.println("<h3 style='color: red; text-align: center;'>Email and Password are required!</h3>");
                return;
            }

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
                    String query = "SELECT f_id FROM faculty WHERE f_email = ? AND f_password = ?";
                    try (PreparedStatement pstmt = conn.prepareStatement(query)) {
                        pstmt.setString(1, email);
                        pstmt.setString(2, password);
                        try (ResultSet rs = pstmt.executeQuery()) {

                            if (rs.next()) {
                                int facultyId = rs.getInt("f_id");

                                HttpSession session = request.getSession();
                                session.setAttribute("f_id", facultyId);

                                response.sendRedirect("facultyprofile"); // Redirect to profile page
                            } else {
                                out.println("<h3 style='color: red; text-align: center;'>Invalid email or password. Please try again.</h3>");
                            }
                        }
                    }
                }
            } catch (SQLException e) {
                e.printStackTrace();
                out.println("<h3 style='color: red; text-align: center;'>Database Error: " + e.getMessage() + "</h3>");
            }
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color: red; text-align: center;'>JDBC Driver not found!</h3>");
        }
    }
}
