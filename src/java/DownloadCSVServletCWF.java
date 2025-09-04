import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/DownloadCSVServletCWF")
public class DownloadCSVServletCWF extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "dixi9113t";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    HttpSession session = request.getSession();
    List<Map<String, String>> results = (List<Map<String, String>>) session.getAttribute("eventResults");

    if (results == null || results.isEmpty()) {
        response.getWriter().println("No data available for CSV download.");
        return;
    }

    response.setContentType("text/csv");
    response.setHeader("Content-Disposition", "attachment; filename=\"event_results.csv\"");

    PrintWriter writer = response.getWriter();
    writer.println("Faculty Name,Designation,Department,Event Name,Event Type,Event Scope,Venue");

    for (Map<String, String> row : results) {
        writer.printf("\"%s\",\"%s\",\"%s\",\"%s\",\"%s\",\"%s\",\"%s\"%n",
            row.get("f_name"),
            row.get("f_desg"),
            row.get("f_department"),
            row.get("cwf_name"),
            row.get("cwf_type"),
            row.get("cwf_scope"),
            row.get("venue"));
    }

    writer.flush();
    writer.close();
}


    private List<Map<String, String>> fetchEventData(Connection conn, String searchValue) {
        List<Map<String, String>> results = new ArrayList<>();

        String query = "SELECT f.f_name, f.f_desg,f.f_department, c.cwf_name, c.cwf_type, c.cwf_scope, c.venue " +
                       "FROM faculty f " +
                       "JOIN cwf c ON f.f_id = c.f_id " +
                       "WHERE LOWER(c.cwf_type) = LOWER(?)";

        try (PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setString(1, searchValue);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, String> row = new HashMap<>();
                    row.put("f_name", rs.getString("f_name"));
                    row.put("f_desg", rs.getString("f_desg"));
                    row.put("f_department", rs.getString("f_department"));
                    row.put("cwf_name", rs.getString("cwf_name"));
                    row.put("cwf_type", rs.getString("cwf_type"));
                    row.put("cwf_scope", rs.getString("cwf_scope"));
                    row.put("venue", rs.getString("venue"));
                    results.add(row);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return results;
    }
}

