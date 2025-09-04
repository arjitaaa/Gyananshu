

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.http.HttpSession;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "dixi9113t";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.sendRedirect("register.html");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Retrieve form parameters
        String title = request.getParameter("title");
        String name = request.getParameter("name");
        String dob = request.getParameter("dob");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String department = request.getParameter("department");
        String designation = request.getParameter("designation");
        int yearJoining = Integer.parseInt(request.getParameter("yearJoining"));

        // Validate password confirmation
        if (!password.equals(confirmPassword)) {
            out.println("<h3>Passwords do not match!</h3>");
            return;
        }

        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
                // Insert data into the faculty table
                String query = "INSERT INTO faculty (f_title, f_name, f_dob, f_gender, f_email, f_password, f_department, f_desg, f_yearofjoining) " +
                               "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
                PreparedStatement pstmt = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);
                pstmt.setString(1, title);
                pstmt.setString(2, name);
                pstmt.setString(3, dob);
                pstmt.setString(4, gender);
                pstmt.setString(5, email);
                pstmt.setString(6, password);
                pstmt.setString(7, department);
                pstmt.setString(8, designation);
                pstmt.setInt(9, yearJoining);

                int rowsInserted = pstmt.executeUpdate();

                if (rowsInserted > 0) {
                    // Get the generated f_id
                    ResultSet rs = pstmt.getGeneratedKeys();
                    if (rs.next()) {
                        int facultyId = rs.getInt(1);

                        // Store f_id in the session
                        HttpSession session = request.getSession();
                        session.setAttribute("faculty_id", facultyId);

                        // Redirect to another servlet or page if needed
                        response.sendRedirect("StoreFacultyServlet");
                    }
                } else {
                    out.println("<h3>Registration failed! Please try again.</h3>");
                }
            }

        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            out.println("<h3>Error: JDBC Driver not found!</h3>");
        } catch (SQLException e) {
            e.printStackTrace();
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}

