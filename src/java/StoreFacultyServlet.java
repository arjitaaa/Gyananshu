import java.io.*;
import java.sql.*;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/StoreFacultyServlet")
@MultipartConfig(maxFileSize = 16177215) // Limit for file uploads (16MB)
public class StoreFacultyServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/gyananshu_java?useSSL=false&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "dixi9113t";
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer facultyId = (Integer) session.getAttribute("faculty_id");
        if (facultyId == null) {
            response.sendRedirect("register.html");
            return;
        }

        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
            String sql = "SELECT * FROM faculty WHERE f_id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, facultyId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                request.setAttribute("f_name", rs.getString("f_name"));
                request.setAttribute("f_email", rs.getString("f_email"));
                request.setAttribute("f_phone", rs.getString("f_phone"));
                request.setAttribute("f_desg", rs.getString("f_desg"));
                request.setAttribute("f_qualif", rs.getString("f_qualif"));
                request.setAttribute("f_expertise", rs.getString("f_expertise"));
                request.setAttribute("f_experience", rs.getInt("f_experience"));
                
                request.getRequestDispatcher("faculty_data_submission.jsp").forward(request, response);
            } else {
                response.sendRedirect("login.html");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession();
        Integer facultyId = (Integer) session.getAttribute("faculty_id");
        if (facultyId == null) {
            out.println("<h3>No faculty data found. Please register first.</h3>");
            return;
        }

        String f_name = request.getParameter("f_name");
        String f_email = request.getParameter("f_email");
        String f_phone = request.getParameter("f_phone");
        String f_desg = request.getParameter("f_desg");
        String f_qualif = request.getParameter("f_qualif");
        String f_expertise = request.getParameter("f_expertise");
        int f_experience = Integer.parseInt(request.getParameter("f_exp"));
        Part f_photo = request.getPart("f_photo");

        InputStream photoStream = (f_photo != null) ? f_photo.getInputStream() : null;

        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
            String sqlFaculty = "UPDATE faculty SET f_name=?, f_email=?, f_phone=?, f_desg=?, f_qualif=?, f_expertise=?, f_experience=?, f_photo=? WHERE f_id=?";
            PreparedStatement statementFaculty = conn.prepareStatement(sqlFaculty);
            statementFaculty.setString(1, f_name);
            statementFaculty.setString(2, f_email);
            statementFaculty.setString(3, f_phone);
            statementFaculty.setString(4, f_desg);
            statementFaculty.setString(5, f_qualif);
            statementFaculty.setString(6, f_expertise);
            statementFaculty.setInt(7, f_experience);
            if (photoStream != null) {
                statementFaculty.setBlob(8, photoStream);
            } else {
                statementFaculty.setNull(8, Types.BLOB);
            }
            statementFaculty.setInt(9, facultyId);
            statementFaculty.executeUpdate();

            String[] pub_titles = request.getParameterValues("pub_title[]");
            String[] pub_types = request.getParameterValues("pub_type[]");
            String[] journal_books = request.getParameterValues("journal_book[]");
            String[] pub_dates = request.getParameterValues("pub_date[]");
            String[] authors = request.getParameterValues("authors[]");
            String[] pub_links = request.getParameterValues("pub_link[]");
            String[] dois = request.getParameterValues("doi[]");
            String[] volumes = request.getParameterValues("volume[]");
            String[] page_nos = request.getParameterValues("page_no[]");
            String[] editors = request.getParameterValues("editor[]");
            String[] publishers = request.getParameterValues("publisher[]");
            String[] pub_categories = request.getParameterValues("pub_category[]");

            if (pub_titles != null && pub_titles.length > 0) {
                String sqlPublication = "INSERT INTO publications (f_id, pub_type, pub_title, journal_book, pub_date, authors, pub_link, doi, volume, page_no, editor, publisher, pub_category) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                PreparedStatement statementPublication = conn.prepareStatement(sqlPublication);
                for (int i = 0; i < pub_titles.length; i++) {
                    statementPublication.setInt(1, facultyId);
                    statementPublication.setString(2, pub_types[i]);
                    statementPublication.setString(3, pub_titles[i]);
                    statementPublication.setString(4, journal_books[i]);
                    statementPublication.setDate(5, Date.valueOf(pub_dates[i]));
                    statementPublication.setString(6, authors[i]);
                    statementPublication.setString(7, pub_links[i]);
                    statementPublication.setString(8, dois[i]);
                    statementPublication.setString(9, volumes[i]);
                    statementPublication.setString(10, page_nos[i]);
                    statementPublication.setString(11, editors[i]);
                    statementPublication.setString(12, publishers[i]);
                    statementPublication.setString(13, pub_categories[i]);
                    statementPublication.addBatch();
                }
                statementPublication.executeBatch();
            }
            
            
            String[] cwf_names = request.getParameterValues("cwf_name[]");
            String[] cwf_types = request.getParameterValues("cwf_type[]");
            String[] cwf_scopes = request.getParameterValues("cwf_scope[]");
            String[] cwf_sdates = request.getParameterValues("cwf_sdate[]");
            String[] cwf_edates = request.getParameterValues("cwf_edate[]");
            Part[] certificates = request.getParts().stream()
                .filter(part -> part.getName().startsWith("certificate"))
                .toArray(Part[]::new);
            String[] venues = request.getParameterValues("venue[]");

            if (cwf_names != null && cwf_names.length > 0) {
                String sqlCWF = "INSERT INTO cwf (f_id, cwf_name, cwf_type, cwf_scope, cwf_sdate, cwf_edate, certificate, venue) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
                PreparedStatement statementCWF = conn.prepareStatement(sqlCWF);
                for (int i = 0; i < cwf_names.length; i++) {
                    statementCWF.setInt(1, facultyId);
                    statementCWF.setString(2, cwf_names[i]);
                    statementCWF.setString(3, cwf_types[i]);
                    statementCWF.setString(4, cwf_scopes[i]);
                    statementCWF.setDate(5, Date.valueOf(cwf_sdates[i]));
                    statementCWF.setDate(6, Date.valueOf(cwf_edates[i]));
                    if (certificates != null && certificates.length > i) {
                        Part certificate = certificates[i];
                        InputStream certificateStream = (certificate != null) ? certificate.getInputStream() : null;
                        if (certificateStream != null) {
                            statementCWF.setBlob(7, certificateStream);
                        } else {
                            statementCWF.setNull(7, Types.BLOB);
                        }
                    } else {
                        statementCWF.setNull(7, Types.BLOB);
                    }
                    statementCWF.setString(8, venues[i]);
                    statementCWF.addBatch();
                }
                statementCWF.executeBatch();
            }
            
            // Handling patent
            String[] titles = request.getParameterValues("patent_title[]");
            String[] inventors = request.getParameterValues("inventors[]");
            String[] applicantNames = request.getParameterValues("applicant_name[]");
            String[] applicationNumbers = request.getParameterValues("application_number[]");
            String[] patentNumbers = request.getParameterValues("patent_number[]");
            String[] filingCountries = request.getParameterValues("filing_country[]");
            String[] subjectCategories = request.getParameterValues("subject_category[]");
            String[] filingDates = request.getParameterValues("filing_date[]");
            String[] publicationDates = request.getParameterValues("publication_date[]");
            String[] statuses = request.getParameterValues("status[]");

            if (titles != null && titles.length > 0) {
                String sql = "INSERT INTO patents (f_id, title, inventors, applicant_name, application_number, patent_number, filing_country, subject_category, filing_date, publication_date, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                PreparedStatement stmt = conn.prepareStatement(sql);

                for (int i = 0; i < titles.length; i++) {
                    // Skip empty records to avoid blank entries in the database
                    if (titles[i] == null || titles[i].trim().isEmpty() ||
                        inventors[i] == null || inventors[i].trim().isEmpty() ||
                        applicationNumbers[i] == null || applicationNumbers[i].trim().isEmpty() ||
                        filingDates[i] == null || filingDates[i].trim().isEmpty() ||
                        statuses[i] == null || statuses[i].trim().isEmpty()) {
                        continue;
                    }

                    // Convert dates safely
                    Date filingDate = null;
                    Date publicationDate = null;
                    try {
                        filingDate = Date.valueOf(filingDates[i]); // Mandatory
                        if (publicationDates[i] != null && !publicationDates[i].trim().isEmpty()) {
                            publicationDate = Date.valueOf(publicationDates[i]); // Optional
                        }
                    } catch (IllegalArgumentException e) {
                        System.err.println("Invalid date format for patent entry " + i);
                        continue; // Skip this entry if date is invalid
                    }

                    // Insert data into database
                    stmt.setInt(1, facultyId); // Corrected to use dynamic faculty ID
                    stmt.setString(2, titles[i]);
                    stmt.setString(3, inventors[i]);
                    stmt.setString(4, (applicantNames != null && applicantNames.length > i) ? applicantNames[i] : "");
                    stmt.setString(5, applicationNumbers[i]);
                    stmt.setString(6, (patentNumbers != null && patentNumbers.length > i) ? patentNumbers[i] : "");
                    stmt.setString(7, (filingCountries != null && filingCountries.length > i) ? filingCountries[i] : "");
                    stmt.setString(8, (subjectCategories != null && subjectCategories.length > i) ? subjectCategories[i] : "");
                    stmt.setDate(9, filingDate);
                    stmt.setDate(10, publicationDate);
                    stmt.setString(11, statuses[i]);

                    stmt.addBatch();
                }
                stmt.executeBatch();
            }
            
             
            response.sendRedirect("index.html");
        } catch (Exception ex) {
            out.println("<p>Error occurred: " + ex.getMessage() + "</p>");
        }
    }
}
