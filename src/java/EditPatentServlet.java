import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/EditPatentServlet")
public class EditPatentServlet extends HttpServlet {
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String JDBC_USERNAME = "root";
    private static final String JDBC_PASSWORD = "dixi9113t";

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
        int newPatentId = -1;

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USERNAME, JDBC_PASSWORD)) {
            conn.setAutoCommit(false);

            if ("editPatent".equals(action)) {
                int patentId = Integer.parseInt(request.getParameter("patent_id"));
                updateSuccess = updatePatent(conn, facultyId, patentId, request);
            } else if ("addPatent".equals(action)) {
                newPatentId = addPatent(conn, facultyId, request);
                updateSuccess = newPatentId > 0;
            } else if ("removePatent".equals(action)) {
                int patentId = Integer.parseInt(request.getParameter("patent_id"));
                updateSuccess = removePatent(conn, facultyId, patentId);
            }

            if (updateSuccess) {
                conn.commit();
                out.write(newPatentId > 0 ? "Success," + newPatentId : "Success");
            } else {
                conn.rollback();
                out.write("Error: Operation failed.");
            }
        } catch (Exception e) {
            out.write("Error: " + e.getMessage());
        }
    }


private boolean updatePatent(Connection conn, int facultyId, int patentId, HttpServletRequest request) throws SQLException {
    String sql = "UPDATE patents SET title=?, inventors=?, applicant_name=?, application_number=?, patent_number=?, filing_country=?, subject_category=?, filing_date=?, publication_date=?, status=? WHERE patent_id=? AND f_id=?";
    
    try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        // Required fields (cannot be null)
        pstmt.setString(1, getParameterValue(request, "title"));
        pstmt.setString(2, getParameterValue(request, "inventors"));
        pstmt.setString(3, getParameterValue(request, "applicant_name"));
        pstmt.setString(4, getParameterValue(request, "application_number"));
        pstmt.setString(5, getParameterValue(request, "patent_number"));
        pstmt.setString(6, getParameterValue(request, "filing_country"));
        pstmt.setString(7, getParameterValue(request, "subject_category"));

        // Handle nullable date fields
        pstmt.setDate(8, getDateParameter(request, "filing_date"));
        pstmt.setDate(9, getDateParameter(request, "publication_date"));

        // Required status field
        pstmt.setString(10, getParameterValue(request, "status"));

        // Primary key conditions
        pstmt.setInt(11, patentId);
        pstmt.setInt(12, facultyId);

        return pstmt.executeUpdate() > 0;
    }
}

// Helper method: Returns empty string instead of null for VARCHAR fields
private String getParameterValue(HttpServletRequest request, String param) {
    String value = request.getParameter(param);
    return (value != null) ? value.trim() : ""; // Return empty string instead of null
}


// Helper method: Convert date fields or return null if empty (with validation)
private Date getDateParameter(HttpServletRequest request, String param) throws IllegalArgumentException {
    String dateStr = request.getParameter(param);
    if (dateStr != null && !dateStr.trim().isEmpty()) {
        LocalDate date = LocalDate.parse(dateStr);
        LocalDate minDate = LocalDate.of(1990, 1, 1);
        LocalDate maxDate = LocalDate.now();

        if (date.isBefore(minDate) || date.isAfter(maxDate)) {
            throw new IllegalArgumentException(param + " must be between 1990 and today.");
        }

        return Date.valueOf(date);
    }
    return null;
}



    private int addPatent(Connection conn, int facultyId, HttpServletRequest request) throws SQLException {
    String sql = "INSERT INTO patents (f_id, title, inventors, applicant_name, application_number, patent_number, filing_country, subject_category, filing_date, publication_date, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
        pstmt.setInt(1, facultyId);
        pstmt.setString(2, request.getParameter("title"));
        pstmt.setString(3, request.getParameter("inventors"));
        pstmt.setString(4, request.getParameter("applicant_name"));
        pstmt.setString(5, request.getParameter("application_number"));
        pstmt.setString(6, request.getParameter("patent_number"));
        pstmt.setString(7, request.getParameter("filing_country"));
        pstmt.setString(8, request.getParameter("subject_category"));

        // Handle Filing Date (required)
        String filingDateStr = request.getParameter("filing_date");
        if (filingDateStr == null || filingDateStr.isEmpty()) {
            throw new SQLException("Filing date is required.");
        }
        pstmt.setDate(9, Date.valueOf(filingDateStr));

        // Handle Publication Date (optional)
        String publicationDateStr = request.getParameter("publication_date");
        if (publicationDateStr == null || publicationDateStr.isEmpty()) {
            pstmt.setNull(10, Types.DATE);
        } else {
            pstmt.setDate(10, Date.valueOf(publicationDateStr));
        }

        pstmt.setString(11, request.getParameter("status"));

        int affectedRows = pstmt.executeUpdate();
        if (affectedRows > 0) {
            try (ResultSet generatedKeys = pstmt.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    return generatedKeys.getInt(1);
                }
            }
        }
    }
    return -1; // Return -1 if the insert failed
}


    private boolean removePatent(Connection conn, int facultyId, int patentId) throws SQLException {
        String sql = "DELETE FROM patents WHERE patent_id=? AND f_id=?";
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, patentId);
            pstmt.setInt(2, facultyId);
            return pstmt.executeUpdate() > 0;
        }
    }
}