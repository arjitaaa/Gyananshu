
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EditFacultyServlet")
public class EditFacultyServlet extends HttpServlet {
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String JDBC_USERNAME = "root";
    private static final String JDBC_PASSWORD = "dixi9113t";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.sendRedirect("facultyprofile.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("f_id") == null) {
            out.write("Error: User not authenticated.");
            return;
        }

        int facultyId = (int) session.getAttribute("f_id");
        String action = request.getParameter("action");
        boolean updateSuccess = false;
        int newPubId = -1;

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USERNAME, JDBC_PASSWORD)) {
            conn.setAutoCommit(false); // Ensure atomic transactions

            if ("editPublication".equals(action)) {
                int pubId = Integer.parseInt(request.getParameter("pub_id"));
                updateSuccess = updatePublication(conn, facultyId, pubId, request);
            } else if ("addPublication".equals(action)) {
                newPubId = addPublication(conn, facultyId, request);
                updateSuccess = newPubId > 0;
            } else if ("removePublication".equals(action)) {
                int pubId = Integer.parseInt(request.getParameter("pub_id"));
                updateSuccess = removePublication(conn, facultyId, pubId);
            } else {
                updateSuccess = handleFacultyUpdate(conn, facultyId, request);
            }

            if (updateSuccess) {
                conn.commit();
                out.write(newPubId > 0 ? "Success," + newPubId : "Success");
            } else {
                conn.rollback();
                out.write("Error: Update failed.");
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            out.write("Error: Database error.");
        }
    }

    private boolean handleFacultyUpdate(Connection conn, int facultyId, HttpServletRequest request) throws SQLException {
        String designation = request.getParameter("f_desg");
        String qualification = request.getParameter("f_qualif");
        String expertise = request.getParameter("f_expertise");
        String email = request.getParameter("f_email");
        String phone = request.getParameter("f_phone");
        String experienceStr = request.getParameter("f_experience");

        if (!isEmpty(designation) && !isEmpty(qualification) && !isEmpty(expertise)) {
            return updateFacultyDetails(conn, facultyId, designation.trim(), qualification.trim(), expertise.trim());
        } else if (!isEmpty(email) && !isEmpty(phone)) {
            return updateContactInfo(conn, facultyId, email.trim(), phone.trim());
        } else if (!isEmpty(experienceStr)) {
            return updateExperience(conn, facultyId, Integer.parseInt(experienceStr.trim()));
        }
        return false;
    }

    private boolean updatePublication(Connection conn, int facultyId, int pubId, HttpServletRequest request) throws SQLException {
    String query = "UPDATE publications SET pub_type = ?, pub_title = ?, journal_book = ?, pub_date = ?, authors = ?, pub_category = ?, pub_link = ?, doi = ?, volume = ?, page_no = ?, editor = ?, publisher = ? WHERE pub_id = ? AND f_id = ?";
    
    try (PreparedStatement stmt = conn.prepareStatement(query)) {
        stmt.setString(1, request.getParameter("pub_type"));
        stmt.setString(2, request.getParameter("pub_title"));
        stmt.setString(3, request.getParameter("journal_book"));
        stmt.setString(4, request.getParameter("pub_date"));
        stmt.setString(5, request.getParameter("authors"));
        stmt.setString(6, request.getParameter("pub_category"));
        stmt.setString(7, request.getParameter("pub_link"));
        stmt.setString(8, request.getParameter("doi"));
        stmt.setString(9, request.getParameter("volume"));
        stmt.setString(10, request.getParameter("page_no"));
        stmt.setString(11, request.getParameter("editor"));
        stmt.setString(12, request.getParameter("publisher"));
        stmt.setInt(13, pubId);
        stmt.setInt(14, facultyId);

        return stmt.executeUpdate() > 0;
    }
}


    private int addPublication(Connection conn, int facultyId, HttpServletRequest request) {
    String query = "INSERT INTO publications (f_id, pub_type, pub_title, journal_book, pub_date, authors, pub_category, pub_link, doi, volume, page_no, editor, publisher) " +
                   "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    try (PreparedStatement stmt = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
        stmt.setInt(1, facultyId);
        stmt.setString(2, request.getParameter("pub_type"));
        stmt.setString(3, request.getParameter("pub_title"));
        stmt.setString(4, request.getParameter("journal_book"));
        stmt.setString(5, request.getParameter("pub_date"));
        stmt.setString(6, request.getParameter("authors"));
        stmt.setString(7, request.getParameter("pub_category"));
        stmt.setString(8, request.getParameter("pub_link"));
        stmt.setString(9, request.getParameter("doi"));
        stmt.setString(10, request.getParameter("volume"));
        stmt.setString(11, request.getParameter("page_no"));
        stmt.setString(12, request.getParameter("editor"));
        stmt.setString(13, request.getParameter("publisher"));

        int affectedRows = stmt.executeUpdate();
        if (affectedRows > 0) {
            try (ResultSet rs = stmt.getGeneratedKeys()) {
                if (rs.next()) {
                    int newPubId = rs.getInt(1);
                    System.out.println("New Publication ID: " + newPubId); // Debugging
                    return newPubId;
                }
            }
        }
    } catch (SQLException e) {
        System.err.println("SQL Error in addPublication: " + e.getMessage());
        e.printStackTrace();
    }
    return -1;
}


    private boolean removePublication(Connection conn, int facultyId, int pubId) throws SQLException {
     String query = "DELETE FROM publications WHERE pub_id = ? AND f_id = ?";  

     try (PreparedStatement stmt = conn.prepareStatement(query)) {
         stmt.setInt(1, pubId);
         stmt.setInt(2, facultyId);

         System.out.println("Executing SQL: " + stmt.toString());  

         int rowsAffected = stmt.executeUpdate();
         System.out.println("Rows Affected: " + rowsAffected);  // Log number of deleted rows

         if (rowsAffected > 0) {
             System.out.println("Publication deleted successfully.");
             return true;
         } else {
             System.out.println("Deletion failed: No matching record found.");
             return false;
         }
     } catch (SQLException e) {
         System.err.println("SQL Error during deletion: " + e.getMessage());
         throw e;
     }
}




    private boolean updateFacultyDetails(Connection conn, int facultyId, String designation, String qualification, String expertise) throws SQLException {
        String query = "UPDATE faculty SET f_desg = ?, f_qualif = ?, f_expertise = ? WHERE f_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, designation);
            stmt.setString(2, qualification);
            stmt.setString(3, expertise);
            stmt.setInt(4, facultyId);
            return stmt.executeUpdate() > 0;
        }
    }

    private boolean updateContactInfo(Connection conn, int facultyId, String email, String phone) throws SQLException {
        String query = "UPDATE faculty SET f_email = ?, f_phone = ? WHERE f_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            stmt.setString(2, phone);
            stmt.setInt(3, facultyId);
            return stmt.executeUpdate() > 0;
        }
    }

    private boolean updateExperience(Connection conn, int facultyId, int experience) throws SQLException {
        String query = "UPDATE faculty SET f_experience = ? WHERE f_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, experience);
            stmt.setInt(2, facultyId);
            return stmt.executeUpdate() > 0;
        }
    }

    private boolean isEmpty(String str) {
        return str == null || str.trim().isEmpty();
    }
}

