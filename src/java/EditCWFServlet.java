import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/EditCWFServlet")
@MultipartConfig(maxFileSize = 16 * 1024 * 1024) // 16MB max file size
public class EditCWFServlet extends HttpServlet {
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
        boolean success = false;
        int newCwfId = -1;

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USERNAME, JDBC_PASSWORD)) {
            conn.setAutoCommit(false);

            if ("editCWF".equals(action)) {
                int cwfId = Integer.parseInt(request.getParameter("cwf_id"));
                success = updateCWF(conn, facultyId, cwfId, request);
            } else if ("addCWF".equals(action)) {
                newCwfId = addCWF(conn, facultyId, request);
                success = newCwfId > 0;
            } else if ("removeCWF".equals(action)) {
                int cwfId = Integer.parseInt(request.getParameter("cwf_id"));
                success = removeCWF(conn, facultyId, cwfId);
            }

            if (success) {
                conn.commit();
                if (newCwfId > 0) {
                    out.write("Success," + newCwfId);
                } else {
                    out.write("Success");
                }
            } else {
                conn.rollback();
                out.write("Error: Operation failed.");
            }
        } catch (SQLException | NumberFormatException e) {
            e.printStackTrace();
            out.write("Error: Database issue.");
        }
    }

    private boolean updateCWF(Connection conn, int facultyId, int cwfId, HttpServletRequest request) throws SQLException, IOException, ServletException {
    // First, fetch the existing certificate if a new one is not provided
    byte[] existingCertificate = null;
    String fetchCertificateQuery = "SELECT certificate FROM cwf WHERE cwf_id = ? AND f_id = ?";
    try (PreparedStatement fetchStmt = conn.prepareStatement(fetchCertificateQuery)) {
        fetchStmt.setInt(1, cwfId);
        fetchStmt.setInt(2, facultyId);
        ResultSet rs = fetchStmt.executeQuery();
        if (rs.next()) {
            existingCertificate = rs.getBytes("certificate"); // Save the existing certificate
        }
    }

    // SQL query: Keep certificate unchanged if no new file is uploaded
    String query = "UPDATE cwf SET cwf_name = ?, cwf_type = ?, cwf_scope = ?, cwf_sdate = ?, cwf_edate = ?, venue = ?, certificate = ? WHERE cwf_id = ? AND f_id = ?";
    try (PreparedStatement stmt = conn.prepareStatement(query)) {
        stmt.setString(1, request.getParameter("cwf_name"));
        stmt.setString(2, request.getParameter("cwf_type"));
        stmt.setString(3, request.getParameter("cwf_scope"));
        stmt.setString(4, request.getParameter("cwf_sdate"));
        stmt.setString(5, request.getParameter("cwf_edate"));
        stmt.setString(6, request.getParameter("venue"));

        // Handle file upload for certificate
        Part filePart = request.getPart("certificate");
        if (filePart != null && filePart.getSize() > 0) {
            InputStream inputStream = filePart.getInputStream();
            stmt.setBlob(7, inputStream); // Update with new certificate
        } else if (existingCertificate != null) {
            stmt.setBytes(7, existingCertificate); // Keep the existing certificate
        } else {
            stmt.setNull(7, java.sql.Types.BLOB); // If no existing certificate, set NULL
        }

        stmt.setInt(8, cwfId);
        stmt.setInt(9, facultyId);

        return stmt.executeUpdate() > 0;
    }
}


    private int addCWF(Connection conn, int facultyId, HttpServletRequest request) throws SQLException, IOException, ServletException {
        String query = "INSERT INTO cwf (f_id, cwf_name, cwf_type, cwf_scope, cwf_sdate, cwf_edate, venue, certificate) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setInt(1, facultyId);
            stmt.setString(2, request.getParameter("cwf_name"));
            stmt.setString(3, request.getParameter("cwf_type"));
            stmt.setString(4, request.getParameter("cwf_scope"));
            stmt.setString(5, request.getParameter("cwf_sdate"));
            stmt.setString(6, request.getParameter("cwf_edate"));
            stmt.setString(7, request.getParameter("venue"));
            
            Part filePart = request.getPart("certificate");
            if (filePart != null && filePart.getSize() > 0) {
                InputStream inputStream = filePart.getInputStream();
                stmt.setBlob(8, inputStream);
            } else {
                stmt.setNull(8, java.sql.Types.BLOB);
            }

            int affectedRows = stmt.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getInt(1); // Return the generated ID of the new workshop
                    }
                }
            }
        }
        return -1;
    }

    private boolean removeCWF(Connection conn, int facultyId, int cwfId) throws SQLException {
        String query = "DELETE FROM cwf WHERE cwf_id = ? AND f_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setInt(1, cwfId);
            stmt.setInt(2, facultyId);
            return stmt.executeUpdate() > 0;
        }
    }
}
