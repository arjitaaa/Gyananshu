


import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DownloadCSVServletPublicationName")
public class DownloadCSVServletPublicationName extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Get search results from session
        List<Map<String, String>> results = (List<Map<String, String>>) request.getSession().getAttribute("results");
        
        if (results == null || results.isEmpty()) {
            response.setContentType("text/plain");
            response.getWriter().write("No results found");
            return;
        }
        
        // Ordered fields as per JSP
        String[][] orderedFields = {
            {"pub_type", "Work Type"},
            {"pub_title", "Title/Chapter"},
            {"journal_book", "Journal/Book Title"},
            {"pub_date", "Date"},  // Date is a compulsory field
            {"authors", "Author"},
            {"pub_category", "Category"},
            {"pub_link", "Url"},
            {"doi", "Doi"},
            {"volume", "Volume"},
            {"page_no", "Page No."},
            {"editor", "Editor"},
            {"publisher", "Publisher"}
        };

        // Determine available columns
        StringBuilder header = new StringBuilder("\"Faculty Name\",\"Designation\",\"Department\"");
        boolean[] includeColumn = new boolean[orderedFields.length];

        for (int i = 0; i < orderedFields.length; i++) {
            for (Map<String, String> row : results) {
                String value = row.get(orderedFields[i][0]);
                if (value != null && !value.isEmpty()) {
                    includeColumn[i] = true;
                    header.append(",\"").append(orderedFields[i][1]).append("\"");
                    break;
                }
            }
        }

        // Set response headers for CSV
        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment; filename=\"publication_results.csv\"");

        try (PrintWriter out = response.getWriter()) {
            // Write CSV Header
            out.println(header);

            // Write CSV Rows
            for (Map<String, String> row : results) {
                StringBuilder csvRow = new StringBuilder();
                csvRow.append("\"").append(sanitize(row.get("f_name"))).append("\",")
                .append("\"").append(sanitize(row.get("f_desg"))).append("\",")
                .append("\"").append(sanitize(row.get("f_department"))).append("\"");


                for (int i = 0; i < orderedFields.length; i++) {
                    if (includeColumn[i]) {
                        String value = row.get(orderedFields[i][0]);
                        if ("pub_date".equals(orderedFields[i][0])) {
                            value = fixDate(value); // Fix date formatting
                        }
                        csvRow.append(",\"").append(sanitize(value)).append("\"");
                    }
                }

                out.println(csvRow);
            }
        }
    }

    // Utility method to handle commas and double quotes inside values
    private String sanitize(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("\"", "\"\"");  // Escape double quotes
    }

    // Fix date formatting to prevent '####' issue in Excel
    private String fixDate(String date) {
        if (date == null || date.isEmpty()) {
            return "";
        }
        return " " + date; // Prefix with apostrophe to treat as text
    }
}
