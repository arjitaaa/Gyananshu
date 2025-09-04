import java.io.*;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.util.Base64;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "dixi9113t";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.sendRedirect("search.html");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String searchType = request.getParameter("searchCriteria").trim();
        String searchValue = request.getParameter("searchInput").trim();
        String searchOption = request.getParameter("searchOption").trim();
        String startDate = request.getParameter("startDate") != null ? request.getParameter("startDate").trim() : null;
        String endDate = request.getParameter("endDate") != null ? request.getParameter("endDate").trim() : null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
                if ("facultyName".equals(searchType)) {
                    searchByFacultyName(conn, request, response, searchValue, searchOption);
                } else if ("designation".equals(searchType)) {
                    searchByDesignation(conn, request, response, searchValue, searchOption);
                } else if ("PublicationDateRange".equals(searchType)) {
                    searchByPublicationDateRange(conn, request, response, startDate, endDate);
                } else if ("expertise".equals(searchType)) {
                    searchByExpertise(conn, request, response, searchValue);
                }
                else if("publicationType".equals(searchType)){
                        searchByPublicationType(conn,  request, response, searchValue);
                }
                 else if ("publicationName".equals(searchType)) {
                    searchByPublicationName(conn, request, response, searchValue);
                 }
                else if("Department".equals(searchType)){
                        searchByDepartmentName(conn, request, response, searchValue);
        
                }
                   
                else if ("event".equals(searchType) && startDate != null && endDate != null) {
                    searchByEvent(conn, request, response, startDate, endDate, searchValue);
                } else {
                    out.println("<h3>Error: Invalid search criteria or missing date range for event search!</h3>");
                }
            } catch (SQLException e) {
                e.printStackTrace(out);
                out.println("<h3>Database Error: " + e.getMessage() + "</h3>");
            }
        } catch (ClassNotFoundException e) {
            e.printStackTrace(out);
            out.println("<h3>Error: JDBC Driver not found!</h3>");
        }
    }

    private void searchByFacultyName(Connection conn, HttpServletRequest request, HttpServletResponse response, String searchValue, String searchOption) throws SQLException, ServletException, IOException {
        String query = "SELECT f_name, f_desg,f_expertise,f_department, f_photo FROM faculty WHERE f_name LIKE ?";
        if ("exact".equals(searchOption)) {
            query = "SELECT f_name, f_desg, f_expertise,f_department, f_photo FROM faculty WHERE f_name = ?";
        }

        try (PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setString(1, "exact".equals(searchOption) ? searchValue : "%" + searchValue + "%");
            try (ResultSet rs = pstmt.executeQuery()) {
                List<Map<String, String>> results = new ArrayList<>();

                while (rs.next()) {
                    Map<String, String> row = new HashMap<>();
                    row.put("f_name", rs.getString("f_name"));
                    row.put("f_desg", rs.getString("f_desg"));
                    row.put("f_expertise", rs.getString("f_expertise"));
                    row.put("f_department", rs.getString("f_department"));

                    // Convert photo bytes to Base64
                    byte[] photoBytes = rs.getBytes("f_photo");
                    if (photoBytes != null) {
                        String encodedPhoto = Base64.getEncoder().encodeToString(photoBytes);
                        row.put("f_photo", encodedPhoto);
                    } else {
                        row.put("f_photo", ""); // Default if no photo
                    }

                    results.add(row);
                }
                HttpSession session = request.getSession();
                if (results == null || results.isEmpty()) {
                    request.setAttribute("errorMessage", "No results found.");
                    request.getSession().removeAttribute("results"); // Important line
                } else {
                    request.getSession().setAttribute("results", results);
                }

                request.getRequestDispatcher("facultyResults.jsp").forward(request, response);
            }
        }
    }


    // Similar methods for other search types like `searchByDesignation`, `searchByYearOfPublication`, etc.

    private void searchByDesignation(Connection conn, HttpServletRequest request, HttpServletResponse response, String searchValue, String searchOption) throws SQLException, ServletException, IOException {
        String query = "SELECT f_name, f_desg, f_expertise,f_department, f_photo FROM faculty WHERE f_desg LIKE ?";
        if ("exact".equals(searchOption)) {
            query = "SELECT f_name, f_desg, f_expertise, f_department,f_photo FROM faculty WHERE f_desg = ?";
        }

        try (PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setString(1, "exact".equals(searchOption) ? searchValue : "%" + searchValue + "%");
            try (ResultSet rs = pstmt.executeQuery()) {
                List<Map<String, String>> results = new ArrayList<>();

                while (rs.next()) {
                    Map<String, String> row = new HashMap<>();
                    row.put("f_name", rs.getString("f_name"));
                    row.put("f_desg", rs.getString("f_desg"));
                    row.put("f_expertise", rs.getString("f_expertise"));
                    row.put("f_department", rs.getString("f_department"));

                    byte[] photoBytes = rs.getBytes("f_photo");
                    if (photoBytes != null) {
                        String encodedPhoto = Base64.getEncoder().encodeToString(photoBytes);
                        row.put("f_photo", encodedPhoto);
                    } else {
                        row.put("f_photo", ""); // Default if no photo
                    }

                    results.add(row);
                }
                HttpSession session = request.getSession();
                if (results == null || results.isEmpty()) {
                    request.setAttribute("errorMessage", "No results found.");
                    request.getSession().removeAttribute("results"); // Important line
                } else {
                    request.getSession().setAttribute("results", results);
                }
                request.getRequestDispatcher("designationResults.jsp").forward(request, response);
            }
        }
    }


    


    private void searchByPublicationDateRange(Connection conn, HttpServletRequest request, HttpServletResponse response, String startDate, String endDate) 
        throws SQLException, ServletException, IOException {
    
   String query = "SELECT faculty.f_name, faculty.f_desg,faculty.f_department, publications.pub_title, publications.pub_type, " +
               "publications.pub_link, publications.journal_book, DATE(publications.pub_date) AS pub_date, " +
               "publications.authors, publications.doi, publications.volume, publications.page_no, " +
               "publications.editor, publications.publisher, publications.pub_category " +
               "FROM faculty " +
               "JOIN publications ON faculty.f_id = publications.f_id " +
               "WHERE publications.pub_date BETWEEN ? AND ? " +
               "ORDER BY publications.pub_date DESC"; // Sorting in decreasing order


    try (PreparedStatement pstmt = conn.prepareStatement(query)) {
        pstmt.setString(1, startDate);
        pstmt.setString(2, endDate);
        
        try (ResultSet rs = pstmt.executeQuery()) {
            List<Map<String, String>> resultsList = new ArrayList<>();

            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("f_name", rs.getString("f_name"));
                row.put("f_desg", rs.getString("f_desg"));
                row.put("f_department", rs.getString("f_department"));
                row.put("pub_title", rs.getString("pub_title"));
                row.put("pub_type", rs.getString("pub_type"));
                row.put("journal_book", rs.getString("journal_book"));
                row.put("pub_date", rs.getString("pub_date"));  // Now fetching the full date
                row.put("authors", rs.getString("authors"));
                row.put("pub_link", rs.getString("pub_link"));
                row.put("doi", rs.getString("doi"));
                row.put("volume", rs.getString("volume"));
                row.put("page_no", rs.getString("page_no"));
                row.put("editor", rs.getString("editor"));
                row.put("publisher", rs.getString("publisher"));
                row.put("pub_category", rs.getString("pub_category"));

                resultsList.add(row);
            }

            if (resultsList.isEmpty()) {
                request.setAttribute("errorMessage", "No publications found within the given date range.");
            } else {
                request.setAttribute("resultsList", resultsList); // Store results in request
                request.getSession().setAttribute("resultsForCSV", resultsList); // Store in session for CSV download
            }

            request.setAttribute("startDate", startDate); 
            request.setAttribute("endDate", endDate); 
            request.getRequestDispatcher("publicationDateRangeResults.jsp").forward(request, response);
        }
    }
}


    
    
    private void searchByExpertise(Connection conn, HttpServletRequest request, HttpServletResponse response, String searchValue) 
        throws SQLException, ServletException, IOException {

    String query = "SELECT f_name, f_desg, f_expertise,f_department, f_photo FROM faculty WHERE f_expertise LIKE ?";

    try (PreparedStatement pstmt = conn.prepareStatement(query)) {
        pstmt.setString(1, "%" + searchValue + "%");
        
        try (ResultSet rs = pstmt.executeQuery()) {
            List<Map<String, String>> results = new ArrayList<>();

            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("f_name", rs.getString("f_name"));
                row.put("f_desg", rs.getString("f_desg"));
                row.put("f_expertise", rs.getString("f_expertise"));
                row.put("f_department", rs.getString("f_department"));

                // Convert photo bytes to Base64
                byte[] photoBytes = rs.getBytes("f_photo");
                if (photoBytes != null) {
                    String encodedPhoto = Base64.getEncoder().encodeToString(photoBytes);
                    row.put("f_photo", encodedPhoto);
                } else {
                    row.put("f_photo", ""); // Default if no photo
                }

                results.add(row);
            }

            if (results.isEmpty()) {
                request.setAttribute("errorMessage", "No results found for the given expertise.");
            } else {
                request.setAttribute("results", results);
                request.getSession().setAttribute("resultsForCSV", results); // Store for CSV download
            }

            request.setAttribute("searchValue", searchValue); // Pass the search expertise value
            request.getRequestDispatcher("expertiseResults.jsp").forward(request, response);
        }
    }
}

    // Publication --------------------------------------------------------------
        
      private void searchByPublicationName(Connection conn, HttpServletRequest request, HttpServletResponse response, String searchValue) 
        throws SQLException, ServletException, IOException {
    String query = "SELECT faculty.f_name, faculty.f_desg,faculty.f_department,publications.pub_title, publications.pub_type, " +
                   "publications.journal_book, publications.pub_date, publications.authors, publications.pub_link, " +
                   "publications.doi, publications.volume, publications.page_no, publications.editor, " +
                   "publications.publisher, publications.pub_category " +
                   "FROM faculty " +
                   "JOIN publications ON faculty.f_id = publications.f_id " +
                   "WHERE publications.pub_title LIKE ?";

    try (PreparedStatement pstmt = conn.prepareStatement(query)) {
        pstmt.setString(1, "%" + searchValue + "%");
        try (ResultSet rs = pstmt.executeQuery()) {
            List<Map<String, String>> results = new ArrayList<>();

            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("f_name", rs.getString("f_name"));
                row.put("f_desg", rs.getString("f_desg"));
                row.put("f_department", rs.getString("f_department"));
                row.put("pub_title", rs.getString("pub_title"));
                row.put("pub_type", rs.getString("pub_type"));
                row.put("journal_book", rs.getString("journal_book"));
                row.put("pub_date", rs.getString("pub_date"));
                row.put("authors", rs.getString("authors"));
                row.put("pub_link", rs.getString("pub_link"));
                row.put("doi", rs.getString("doi"));
                row.put("volume", rs.getString("volume"));
                row.put("page_no", rs.getString("page_no"));
                row.put("editor", rs.getString("editor"));
                row.put("publisher", rs.getString("publisher"));
                row.put("pub_category", rs.getString("pub_category"));
                results.add(row);
            }

            if (results.isEmpty()) {
                request.setAttribute("errorMessage", "No publications found for the given title.");
            } else {
                request.setAttribute("results", results);
                request.getSession().setAttribute("results", results);
            }

            request.getRequestDispatcher("publicationNameResults.jsp").forward(request, response);
        }
    }
}

// Publication Type
      
// Publication Type Search --------------------------------------------------

private void searchByPublicationType(Connection conn, HttpServletRequest request, HttpServletResponse response, String searchValue) 
        throws SQLException, ServletException, IOException {
    
    String query = "SELECT faculty.f_name, faculty.f_desg, faculty.f_department,publications.pub_type, publications.pub_title, " +
               "publications.journal_book, publications.pub_date, publications.authors, publications.pub_link, " +
               "publications.doi, publications.volume, publications.page_no, publications.editor, " +
               "publications.publisher, publications.pub_category " +
               "FROM faculty " +
               "JOIN publications ON faculty.f_id = publications.f_id " +
               "WHERE publications.pub_type LIKE ? " +
               "ORDER BY publications.pub_date DESC";


    try (PreparedStatement pstmt = conn.prepareStatement(query)) {
        pstmt.setString(1, searchValue);

        try (ResultSet rs = pstmt.executeQuery()) {
            List<Map<String, String>> results = new ArrayList<>();

            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("f_name", rs.getString("f_name"));
                row.put("f_desg", rs.getString("f_desg"));
                row.put("f_department", rs.getString("f_department"));
                row.put("pub_type", rs.getString("pub_type"));
                row.put("pub_title", rs.getString("pub_title"));
                row.put("journal_book", rs.getString("journal_book"));
                row.put("pub_date", rs.getString("pub_date")); // Ensure proper date handling
                row.put("authors", rs.getString("authors"));
                row.put("pub_link", rs.getString("pub_link"));
                row.put("doi", rs.getString("doi"));
                row.put("volume", rs.getString("volume"));
                row.put("page_no", rs.getString("page_no"));
                row.put("editor", rs.getString("editor"));
                row.put("publisher", rs.getString("publisher"));
                row.put("pub_category", rs.getString("pub_category"));

                results.add(row);
            }

            if (results.isEmpty()) {
                request.setAttribute("errorMessage", "No publications found for the given type.");
            } else {
                request.setAttribute("results", results);
                request.getSession().setAttribute("results", results);
            }

            request.getRequestDispatcher("publicationTypeResults.jsp").forward(request, response);
        }
    }
}

      
// ----------------------------- DEPARTMENT WISE ---------------------------


private void searchByDepartmentName(Connection conn, HttpServletRequest request, HttpServletResponse response, String searchValue)
        throws SQLException, ServletException, IOException {

    String query = "SELECT f_name, f_desg, f_expertise,f_department,f_photo FROM faculty WHERE f_department LIKE ?";

    try (PreparedStatement pstmt = conn.prepareStatement(query)) {
        pstmt.setString(1, "%" + searchValue + "%");

        try (ResultSet rs = pstmt.executeQuery()) {
            List<Map<String, String>> results = new ArrayList<>();

            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("f_name", rs.getString("f_name"));
                row.put("f_desg", rs.getString("f_desg"));
                row.put("f_expertise", rs.getString("f_expertise"));
                row.put("f_department", rs.getString("f_department"));

                // Convert photo to Base64
                byte[] photoBytes = rs.getBytes("f_photo");
                if (photoBytes != null) {
                    String encodedPhoto = Base64.getEncoder().encodeToString(photoBytes);
                    row.put("f_photo", encodedPhoto);
                } else {
                    row.put("f_photo", ""); // No photo available
                }

                results.add(row);
            }

            HttpSession session = request.getSession();
            if (results == null || results.isEmpty()) {
                    request.setAttribute("errorMessage", "No results found.");
                    request.getSession().removeAttribute("results"); // Important line
                } else {
                    request.getSession().setAttribute("results", results);
                }
            request.getRequestDispatcher("departmentResults.jsp").forward(request, response);
        }
    }
}


      
      //Event -------------------------------------------------------------
      
      

    private void searchByEvent(Connection conn, HttpServletRequest request, HttpServletResponse response, String startDate, String endDate, String searchValue) 
        throws SQLException, ServletException, IOException {
    
    if (startDate == null || startDate.isEmpty() || endDate == null || endDate.isEmpty()) {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Please choose both start and end dates.');");
        out.println("window.history.back();");
        out.println("</script>");
        out.close();
        return;
    }

    String query = "SELECT f.f_name, f.f_desg,f.f_department, c.cwf_name, c.cwf_type, c.cwf_scope, c.certificate, c.venue " +
                   "FROM faculty f " +
                   "JOIN cwf c ON f.f_id = c.f_id " +
                   "WHERE LOWER(c.cwf_type) = LOWER(?) " +
                   "AND c.cwf_sdate <= ? " +
                   "AND c.cwf_edate >= ?";

    try (PreparedStatement pstmt = conn.prepareStatement(query)) {
        pstmt.setString(1, searchValue);
        pstmt.setDate(2, Date.valueOf(endDate));
        pstmt.setDate(3, Date.valueOf(startDate));

        try (ResultSet rs = pstmt.executeQuery()) {
            List<Map<String, String>> results = new ArrayList<>();

            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("f_name", rs.getString("f_name"));
                row.put("f_desg", rs.getString("f_desg"));
                row.put("f_department", rs.getString("f_department"));
                row.put("cwf_name", rs.getString("cwf_name"));
                row.put("cwf_type", rs.getString("cwf_type"));
                row.put("cwf_scope", rs.getString("cwf_scope"));
                row.put("venue", rs.getString("venue"));

                Blob certificateBlob = rs.getBlob("certificate");
                if (certificateBlob != null && certificateBlob.length() > 0) {
                    byte[] certificateBytes = certificateBlob.getBytes(1, (int) certificateBlob.length());
                    String base64Certificate = Base64.getEncoder().encodeToString(certificateBytes);
                    row.put("certificate", base64Certificate);
                } else {
                    row.put("certificate", "No Certificate Available");
                }

                results.add(row);
            }

            HttpSession session = request.getSession();
            session.setAttribute("searchValue", searchValue);
            session.setAttribute("eventResults", results);
            
            if (results.isEmpty()) {
                request.setAttribute("errorMessage", "No events found for the specified type and date range.");
            } else {
                request.setAttribute("results", results);
            }

            request.getRequestDispatcher("eventResults.jsp").forward(request, response);
        }
    }
}

    
    private String encodeImage(byte[] imageBytes) {
        return imageBytes != null ? Base64.getEncoder().encodeToString(imageBytes) : "";
    }
}





