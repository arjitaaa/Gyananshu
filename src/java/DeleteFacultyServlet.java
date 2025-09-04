import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

import java.sql.*;

@WebServlet("/deleteFaculty")
public class DeleteFacultyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String facultyId = request.getParameter("facultyId");

        Connection conn = null;
        PreparedStatement checkStmt = null, deletePubStmt = null, deleteCwfStmt = null, deletePatentStmt = null, deleteFacultyStmt = null;

        try {
            
            Class.forName("com.mysql.cj.jdbc.Driver");

            
            String dbURL = "jdbc:mysql://localhost:3306/gyananshu_java"; // change if your DB name is different
            String dbUser = "root";
            String dbPass = "dixi9113t"; // your MySQL password
            conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

            
            checkStmt = conn.prepareStatement("SELECT * FROM faculty WHERE f_id = ?");
            checkStmt.setString(1, facultyId);
            ResultSet rs = checkStmt.executeQuery();

            if (!rs.next()) {
                response.setContentType("application/json");
                response.getWriter().write("{\"status\":\"error\", \"message\":\"Faculty ID not found.\"}");
                return;
            }

            
            deletePubStmt = conn.prepareStatement("DELETE FROM publications WHERE f_id = ?");
            deletePubStmt.setString(1, facultyId);
            deletePubStmt.executeUpdate();

            
            deleteCwfStmt = conn.prepareStatement("DELETE FROM cwf WHERE f_id = ?");
            deleteCwfStmt.setString(1, facultyId);
            deleteCwfStmt.executeUpdate();

            
            deletePatentStmt = conn.prepareStatement("DELETE FROM patents WHERE f_id = ?");
            deletePatentStmt.setString(1, facultyId);
            deletePatentStmt.executeUpdate();

            
            deleteFacultyStmt = conn.prepareStatement("DELETE FROM faculty WHERE f_id = ?");
            deleteFacultyStmt.setString(1, facultyId);
            deleteFacultyStmt.executeUpdate();

            
            response.setContentType("application/json");
            response.getWriter().write("{\"status\":\"success\"}");

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"status\":\"error\", \"message\":\"Internal server error.\"}");
        } finally {
            try { if (checkStmt != null) checkStmt.close(); } catch (Exception ignored) {}
            try { if (deletePubStmt != null) deletePubStmt.close(); } catch (Exception ignored) {}
            try { if (deleteCwfStmt != null) deleteCwfStmt.close(); } catch (Exception ignored) {}
            try { if (deletePatentStmt != null) deletePatentStmt.close(); } catch (Exception ignored) {}
            try { if (deleteFacultyStmt != null) deleteFacultyStmt.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}
