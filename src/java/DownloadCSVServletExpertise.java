import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DownloadCSVServletExpertise")
public class DownloadCSVServletExpertise extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Retrieve results from session
        List<Map<String, String>> results = (List<Map<String, String>>) request.getSession().getAttribute("resultsForCSV");

        // Set response type to CSV
        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment; filename=\"faculty_expertise.csv\"");

        try (PrintWriter out = response.getWriter()) {
            // CSV Header
            out.println("Faculty Name,Designation,Expertise,Department");

            if (results != null && !results.isEmpty()) {
                for (Map<String, String> row : results) {
                    out.println(row.get("f_name") + "," +
                                row.get("f_desg") + "," +
                                row.get("f_expertise") + "," +
                                row.get("f_department"));
                }
            } else {
                out.println("No results found");
            }
        }
    }
}
