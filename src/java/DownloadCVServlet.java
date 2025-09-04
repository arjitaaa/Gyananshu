
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;
import java.io.*;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DownloadCVServlet")
public class DownloadCVServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=Faculty_Resume.pdf");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("f_id") == null) {
            response.getWriter().write("Error: User not authenticated.");
            return;
        }

        int facultyId = (int) session.getAttribute("f_id");
        String url = "jdbc:mysql://localhost:3306/gyananshu_java";
        String user = "root";
        String password = "dixi9113t";

        try (Connection conn = DriverManager.getConnection(url, user, password);
             OutputStream outStream = response.getOutputStream()) {

            Class.forName("com.mysql.cj.jdbc.Driver");
            Document document = new Document(PageSize.A4, 50, 50, 50, 50);
            PdfWriter.getInstance(document, outStream);
            document.open();

            String facultyQuery = "SELECT f_title, f_name, f_desg, f_qualif, f_expertise, f_email, f_phone, f_experience FROM faculty WHERE f_id = ?";
            PreparedStatement facultyStmt = conn.prepareStatement(facultyQuery);
            facultyStmt.setInt(1, facultyId);
            ResultSet facultyRs = facultyStmt.executeQuery();

            if (facultyRs.next()) {
                // Header: Faculty Name
                Paragraph header = new Paragraph(facultyRs.getString("f_title") + " " + facultyRs.getString("f_name"),
                        FontFactory.getFont(FontFactory.HELVETICA_BOLD, 22, Font.UNDERLINE, BaseColor.BLACK));
                header.setAlignment(Element.ALIGN_CENTER);
                document.add(header);
                document.add(new Paragraph("\n"));

                // Contact Information
                Font contactFont = FontFactory.getFont(FontFactory.HELVETICA, 12, Font.ITALIC, BaseColor.DARK_GRAY);
                Paragraph contactInfo = new Paragraph("Email: " + facultyRs.getString("f_email") + "  |  Phone: +91 " + facultyRs.getString("f_phone"), contactFont);
                contactInfo.setAlignment(Element.ALIGN_CENTER);
                document.add(contactInfo);
                document.add(new Paragraph("\n"));

                // Professional Details
                addSectionHeader(document, "Professional Details");
                List list = new List(List.UNORDERED);
                list.setIndentationLeft(20);
                list.add(new ListItem("Designation: " + facultyRs.getString("f_desg")));
                list.add(new ListItem("Qualification: " + facultyRs.getString("f_qualif")));
                list.add(new ListItem("Expertise: " + facultyRs.getString("f_expertise")));
                list.add(new ListItem("Experience: " + facultyRs.getInt("f_experience") + " years"));
                document.add(list);
                document.add(new Paragraph("\n"));
            }
            
            // Patents Section
            String patentQuery = "SELECT title, inventors, applicant_name, publication_date FROM patents WHERE f_id = ?";
            PreparedStatement patentStmt = conn.prepareStatement(patentQuery);
            patentStmt.setInt(1, facultyId);
            ResultSet patentRs = patentStmt.executeQuery();

            if (patentRs.next()) {
                addSectionHeader(document, "Patents");
                int count = 1;
                do {
                    Paragraph patentTitle = new Paragraph(count + ". " + patentRs.getString("title"),
                            FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14));
                    document.add(patentTitle);

                    Paragraph patentDetails = new Paragraph("Inventor(s): " + patentRs.getString("inventors") + ", Assignee: " + patentRs.getString("applicant_name") + "\n" +
                            "Published: " + patentRs.getDate("publication_date"),
                            FontFactory.getFont(FontFactory.HELVETICA, 10, Font.ITALIC, BaseColor.DARK_GRAY));
                    document.add(patentDetails);
                    document.add(new Paragraph("\n"));
                    count++;
                } while (patentRs.next());
            }

            // Research Publications
            String pubQuery = "SELECT pub_title, authors, journal_book, volume, YEAR(pub_date) as pub_year, page_no, pub_link FROM publications WHERE f_id = ?";
            PreparedStatement pubStmt = conn.prepareStatement(pubQuery);
            pubStmt.setInt(1, facultyId);
            ResultSet pubRs = pubStmt.executeQuery();

            if (pubRs.next()) {
                addSectionHeader(document, "Research Publications");
                int count = 1;
                do {
                    // **Publication Title**
                    Paragraph pubTitle = new Paragraph(count + ". " + pubRs.getString("pub_title") + " ",
                            FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14, BaseColor.BLACK));

                    // **Publication Link**
                    String pubLink = pubRs.getString("pub_link");
                    if (pubLink != null && !pubLink.isEmpty()) {
                        Anchor link = new Anchor(" [View Paper]", FontFactory.getFont(FontFactory.HELVETICA, 10, Font.UNDERLINE, BaseColor.BLUE));
                        link.setReference(pubLink);
                        pubTitle.add(link);
                    }

                    document.add(pubTitle);

                    // **Publication Details**
                    String authors = pubRs.getString("authors");
                    String journal = pubRs.getString("journal_book");
                    String volume = pubRs.getString("volume") != null ? "Volume " + pubRs.getString("volume") + ", " : "";
                    int pubYear = pubRs.getInt("pub_year");
                    String pageNo = pubRs.getString("page_no") != null ? "Pages " + pubRs.getString("page_no") : "";

                    Paragraph details = new Paragraph(authors + "\n" + journal + ", " + volume + "Year " + pubYear + ", " + pageNo,
                            FontFactory.getFont(FontFactory.HELVETICA, 10, Font.ITALIC, BaseColor.DARK_GRAY));
                    document.add(details);
                    document.add(new Paragraph("\n"));
                    count++;
                } while (pubRs.next());
            }

            // Professional Engagements (Conferences, Workshops, FDPs)
            String cwfQuery = "SELECT cwf_name, cwf_type, cwf_scope, cwf_sdate, cwf_edate, venue FROM cwf WHERE f_id = ?";
            PreparedStatement cwfStmt = conn.prepareStatement(cwfQuery);
            cwfStmt.setInt(1, facultyId);
            ResultSet cwfRs = cwfStmt.executeQuery();

            if (cwfRs.next()) {
                addSectionHeader(document, "Professional Engagements");
                int count = 1;
                do {
                    Paragraph eventTitle = new Paragraph(count + ". " + cwfRs.getString("cwf_name"),
                            FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14));
                    document.add(eventTitle);

                    Paragraph eventDetails = new Paragraph(
                        cwfRs.getString("cwf_type") + " | " + cwfRs.getDate("cwf_sdate") + " to " + cwfRs.getDate("cwf_edate") +
                        " | " + capitalizeFirstLetter(cwfRs.getString("cwf_scope")) + "\n" +
                        cwfRs.getString("venue"),
                        FontFactory.getFont(FontFactory.HELVETICA, 10, Font.ITALIC,BaseColor.DARK_GRAY)
                    );
                    document.add(eventDetails);
                    document.add(new Paragraph("\n"));
                    count++;
                } while (cwfRs.next());
            }

            document.close();
        } catch (Exception e) {
            throw new ServletException("Error generating PDF", e);
        }
    }

    private void addSectionHeader(Document document, String title) throws DocumentException {
        document.add(new Paragraph("\n"));
        PdfPTable table = new PdfPTable(1);
        PdfPCell cell = new PdfPCell(new Phrase(title, FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14, BaseColor.WHITE)));
        cell.setBackgroundColor(BaseColor.DARK_GRAY);
        cell.setPadding(8);
        cell.setHorizontalAlignment(Element.ALIGN_CENTER);
        table.setWidthPercentage(100);
        table.addCell(cell);
        document.add(table);
        document.add(new Paragraph("\n"));
    }

    private String capitalizeFirstLetter(String input) {
        if (input == null || input.isEmpty()) return input;
        return input.substring(0, 1).toUpperCase() + input.substring(1).toLowerCase();
    }
}

