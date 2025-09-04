import java.io.IOException;

import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateAdminServlet")
public class UpdateAdminServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "dixi9113t";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String oldEmail = request.getParameter("old_email"); // original email
        String newEmail = request.getParameter("a_email");   // possibly edited email
        String password = request.getParameter("a_password");
        String phone = request.getParameter("a_phone");
        String pass = request.getParameter("pass");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            String query = "UPDATE admin SET a_email=?, a_password=?, a_phone=?, pass=? WHERE a_email=?";
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setString(1, newEmail);
            pstmt.setString(2, password);
            pstmt.setString(3, phone);
            pstmt.setString(4, pass);
            pstmt.setString(5, oldEmail); // use old email to locate the correct row

            int updatedRows = pstmt.executeUpdate();
            conn.close();

            response.setContentType("text/plain");
            response.getWriter().write(updatedRows > 0 ? "Update Successful" : "Update Failed");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Error: " + e.getMessage());
        }
    }
}
