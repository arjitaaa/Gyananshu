import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/EditProfileServlet")
@MultipartConfig(maxFileSize = 16 * 1024 * 1024) // 16MB max file size
public class EditProfileServlet extends HttpServlet {
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String JDBC_USERNAME = "root";
    private static final String JDBC_PASSWORD = "dixi9113t";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("f_id") == null) {
            response.getWriter().write("Error: User not authenticated.");
            return;
        }

        int facultyId = (int) session.getAttribute("f_id");
        String action = request.getParameter("action");

        if (action == null) {
            response.getWriter().write("Error: Missing action.");
            return;
        }

        boolean success = false;

        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USERNAME, JDBC_PASSWORD)) {
            conn.setAutoCommit(false);

            if ("updateProfile".equals(action)) {
                String facultyTitle = request.getParameter("title");  // Get title
                String facultyName = request.getParameter("name");    // Get name

                if ((facultyTitle != null && !facultyTitle.trim().isEmpty()) || 
                    (facultyName != null && !facultyName.trim().isEmpty())) {
                    success = updateFacultyTitleAndName(conn, facultyId, facultyTitle, facultyName);
                }
            }
            else if ("updatePhoto".equals(action)) {
                Part filePart = request.getPart("new_photo");
                if (filePart != null && filePart.getSize() > 0) {
                    byte[] imageBytes = convertInputStreamToBytes(filePart.getInputStream());
                    success = updateFacultyPhoto(conn, facultyId, imageBytes);
                }
            }

            if (success) {
                conn.commit();
                response.getWriter().write("Success");
            } else {
                conn.rollback();
                response.getWriter().write("Error: Operation failed.");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("Error: Database issue.");
        }
    }

    private boolean updateFacultyTitleAndName(Connection conn, int facultyId, String title, String name) throws SQLException {
    String query = "UPDATE faculty SET f_title = ?, f_name = ? WHERE f_id = ?";
    try (PreparedStatement stmt = conn.prepareStatement(query)) {
        stmt.setString(1, title);
        stmt.setString(2, name);
        stmt.setInt(3, facultyId);
        return stmt.executeUpdate() > 0;
    }
}


    private boolean updateFacultyPhoto(Connection conn, int facultyId, byte[] imageBytes) throws SQLException {
        String query = "UPDATE faculty SET f_photo = ? WHERE f_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setBytes(1, imageBytes);
            stmt.setInt(2, facultyId);
            return stmt.executeUpdate() > 0;
        }
    }

    private byte[] convertInputStreamToBytes(InputStream inputStream) throws IOException {
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
        byte[] buffer = new byte[1024];
        int bytesRead;
        while ((bytesRead = inputStream.read(buffer)) != -1) {
            outputStream.write(buffer, 0, bytesRead);
        }
        return outputStream.toByteArray();
    }
}
