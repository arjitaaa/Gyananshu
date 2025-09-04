import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

@WebServlet("/AdminDataServlet")
public class AdminDataServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "dixi9113t";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json;charset=UTF-8");

        List<JSONObject> adminList = new ArrayList<>();
        
        try (PrintWriter out = response.getWriter()) {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
                String query = "SELECT * FROM admin"; // Fetch all entries
                try (PreparedStatement pstmt = conn.prepareStatement(query);
                     ResultSet rs = pstmt.executeQuery()) {

                    while (rs.next()) {
                        JSONObject adminData = new JSONObject();
                        adminData.put("email", rs.getString("a_email"));
                        adminData.put("password", rs.getString("a_password"));
                        adminData.put("pass", rs.getString("pass"));
                        adminData.put("phone", rs.getString("a_phone") != null ? rs.getString("a_phone") : "N/A");
                        adminList.add(adminData);
                    }
                }
            }

            // Convert list to JSON Array and send response
            JSONArray jsonArray = new JSONArray(adminList);
            out.print(jsonArray);
            out.flush();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database Error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json;charset=UTF-8");

        // Get the original and new values from the request
        String oldEmail = request.getParameter("oldEmail"); // Original email to identify the record
        String newEmail = request.getParameter("newEmail");
        String newPassword = request.getParameter("password");
        String newPass = request.getParameter("pass"); // New pass field
        String newPhone = request.getParameter("phone");

        try (PrintWriter out = response.getWriter()) {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
                // Update query to modify email, password, pass, and phone
                String query = "UPDATE admin SET a_email = ?, a_password = ?, pass = ?, a_phone = ? WHERE a_email = ?";
                try (PreparedStatement pstmt = conn.prepareStatement(query)) {
                    pstmt.setString(1, newEmail);
                    pstmt.setString(2, newPassword);
                    pstmt.setString(3, newPass);
                    pstmt.setString(4, newPhone);
                    pstmt.setString(5, oldEmail);

                    int updatedRows = pstmt.executeUpdate();

                    JSONObject jsonResponse = new JSONObject();
                    if (updatedRows > 0) {
                        jsonResponse.put("status", "success");
                        jsonResponse.put("message", "Admin data updated successfully.");
                    } else {
                        jsonResponse.put("status", "error");
                        jsonResponse.put("message", "Failed to update admin data.");
                    }
                    out.print(jsonResponse);
                    out.flush();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database Error: " + e.getMessage());
        }
    }
}