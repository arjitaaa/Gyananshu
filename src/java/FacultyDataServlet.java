
import java.io.*;
import java.sql.*;
import java.util.ArrayList;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/facultyprofile")
public class FacultyDataServlet extends HttpServlet {

    public static List<Map<String, Object>> convertToList(ResultSet rs) throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        ResultSetMetaData metaData = rs.getMetaData();
        int columnCount = metaData.getColumnCount();

        while (rs.next()) {
            Map<String, Object> row = new HashMap<>();
            for (int i = 1; i <= columnCount; i++) {
                String columnName = metaData.getColumnName(i);
                row.put(columnName, rs.getObject(i));
            }
            list.add(row);
        }
        return list;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String certificateId = request.getParameter("certificate_id");
        if (certificateId != null) {
            downloadCertificate(certificateId, response);
            return;
        }
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");

        String jdbcURL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
        String jdbcUsername = "root";
        String jdbcPassword = "dixi9113t";

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("f_id") == null) {
            response.sendRedirect("login.html");
            return;
        }

        int F_Id = (int) session.getAttribute("f_id");
        Connection conn = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

            String facultyQuery = "SELECT * FROM faculty WHERE f_id = ?";
            PreparedStatement facultyStmt = conn.prepareStatement(facultyQuery);
            facultyStmt.setInt(1, F_Id);
            ResultSet facultyResult = facultyStmt.executeQuery();

            if (facultyResult.next()) {
                String fTitle = facultyResult.getString("f_title"); // Fetch faculty title
                String fName = facultyResult.getString("f_name");   // Fetch faculty name
                String fullName = (fTitle != null ? fTitle + " " : "") + (fName != null ? fName : "Name Not Available");

                request.setAttribute("f_title", fTitle);
                request.setAttribute("f_name", fName);
                request.setAttribute("fullName", fullName);
                //request.setAttribute("f_name", facultyResult.getString("f_name"));
                request.setAttribute("f_email", facultyResult.getString("f_email"));
                request.setAttribute("f_phone", facultyResult.getLong("f_phone"));
                request.setAttribute("f_desg", facultyResult.getString("f_desg"));
                request.setAttribute("f_qualif", facultyResult.getString("f_qualif"));
                request.setAttribute("f_expertise", facultyResult.getString("f_expertise"));
                request.setAttribute("f_experience", facultyResult.getInt("f_experience"));

                byte[] photoBytes = facultyResult.getBytes("f_photo");
                String photoBase64 = (photoBytes != null && photoBytes.length > 0)
                        ? "data:image/jpeg;base64," + Base64.getEncoder().encodeToString(photoBytes)
                        : "default.jpg";
                request.setAttribute("f_photo", photoBase64);

                int facultyId = facultyResult.getInt("f_id");

                String publicationQuery = "SELECT * FROM publications WHERE f_id = ? ORDER BY pub_date DESC;";
                PreparedStatement publicationStmt = conn.prepareStatement(publicationQuery);
                publicationStmt.setInt(1, facultyId);
                ResultSet publicationResult = publicationStmt.executeQuery();
                List<Map<String, Object>> publicationsList = convertToList(publicationResult);
                request.setAttribute("publications", publicationsList);

                String cwfQuery = "SELECT * FROM cwf WHERE f_id = ? ORDER BY cwf_sdate DESC;";
                PreparedStatement cwfStmt = conn.prepareStatement(cwfQuery);
                cwfStmt.setInt(1, facultyId);
                ResultSet cwfResult = cwfStmt.executeQuery();
                List<Map<String, Object>> workshopsList = convertToList(cwfResult);
                request.setAttribute("workshops", workshopsList);
                
                // Fetch Patents
                String patentsQuery = "SELECT * FROM patents WHERE f_id = ? ORDER BY filing_date DESC;";
                PreparedStatement patentsStmt = conn.prepareStatement(patentsQuery);
                patentsStmt.setInt(1, facultyId);
                ResultSet patentsResult = patentsStmt.executeQuery();
                List<Map<String, Object>> patentsList = convertToList(patentsResult);
                request.setAttribute("patents", patentsList);

                RequestDispatcher dispatcher = request.getRequestDispatcher("facultyprofile.jsp");
                dispatcher.forward(request, response);
            } else {
                response.getWriter().println("<h3>No faculty details found!</h3>");
            }
        } catch (Exception e) {
            e.printStackTrace(response.getWriter());
        } finally {
            try {
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace(response.getWriter());
            }
        }
    }

    private void downloadCertificate(String certificateId, HttpServletResponse response) throws IOException {
        String jdbcURL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
        String jdbcUsername = "root";
        String jdbcPassword = "dixi9113t";
        Connection conn = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

            String query = "SELECT certificate FROM cwf WHERE cwf_id = ?";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, certificateId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                byte[] certificateData = rs.getBytes("certificate");

                if (certificateData != null && certificateData.length > 0) {
                    response.setContentType("application/pdf");
                    response.setContentLength(certificateData.length);
                    response.setHeader("Content-Disposition", "attachment; filename=certificate.pdf");

                    OutputStream outStream = response.getOutputStream();
                    outStream.write(certificateData);
                    outStream.flush();
                } else {
                    response.getWriter().println("No certificate found.");
                }
            } else {
                response.getWriter().println("Certificate not found.");
            }
        } catch (Exception e) {
            e.printStackTrace(response.getWriter());
        } finally {
            try {
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace(response.getWriter());
            }
        }
    }
}

