import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;
import java.io.*;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DownloadPhotoCVServlet")
public class DownloadPhotoCVServlet extends HttpServlet {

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

            String facultyQuery = "SELECT f_title, f_name, f_desg, f_qualif, f_expertise, f_email, f_phone, f_experience, f_photo FROM faculty WHERE f_id = ?";
            PreparedStatement facultyStmt = conn.prepareStatement(facultyQuery);
            facultyStmt.setInt(1, facultyId);
            ResultSet facultyRs = facultyStmt.executeQuery();

            if (facultyRs.next()) {
                // Creating a table for photo and details side by side
                PdfPTable headerTable = new PdfPTable(2);
                headerTable.setWidthPercentage(100);
                headerTable.setWidths(new float[]{1, 3}); // 1/4 for image, 3/4 for details
                
                // **Check if photo exists**
                byte[] imgBytes = facultyRs.getBytes("f_photo");
                if (imgBytes != null && imgBytes.length > 0) {
                    Image facultyPhoto = Image.getInstance(imgBytes);
                    facultyPhoto.scaleAbsolute(80, 80); // Set fixed size
                    facultyPhoto.setAlignment(Element.ALIGN_LEFT);
                    PdfPCell imgCell = new PdfPCell(facultyPhoto, false);
                    imgCell.setBorder(Rectangle.NO_BORDER);
                    headerTable.addCell(imgCell);
                } else {
                    PdfPCell imgCell = new PdfPCell(new Phrase("No Photo Available", FontFactory.getFont(FontFactory.HELVETICA, 10, BaseColor.GRAY)));
                    imgCell.setHorizontalAlignment(Element.ALIGN_CENTER);
                    imgCell.setVerticalAlignment(Element.ALIGN_MIDDLE);
                    imgCell.setBorder(Rectangle.NO_BORDER);
                    headerTable.addCell(imgCell);
                }

                // **Faculty Details**
                PdfPCell detailsCell = new PdfPCell();
                detailsCell.setBorder(Rectangle.NO_BORDER);
                detailsCell.addElement(new Paragraph(facultyRs.getString("f_title") + " " + facultyRs.getString("f_name"), 
                            FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18, BaseColor.BLACK)));
                detailsCell.addElement(new Paragraph("Email: " + facultyRs.getString("f_email"), 
                            FontFactory.getFont(FontFactory.HELVETICA, 12, BaseColor.DARK_GRAY)));
                detailsCell.addElement(new Paragraph("Phone: +91 " + facultyRs.getString("f_phone"), 
                            FontFactory.getFont(FontFactory.HELVETICA, 12, BaseColor.DARK_GRAY)));
                headerTable.addCell(detailsCell);
                
                document.add(headerTable);
                document.add(new Paragraph("\n")); // Add spacing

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
                    Paragraph pubTitle = new Paragraph(count + ". " + pubRs.getString("pub_title") + " ",
                            FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14, BaseColor.BLACK));

                    String pubLink = pubRs.getString("pub_link");
                    if (pubLink != null && !pubLink.isEmpty()) {
                        Anchor link = new Anchor(" [View Paper]", FontFactory.getFont(FontFactory.HELVETICA, 10, Font.UNDERLINE, BaseColor.BLUE));
                        link.setReference(pubLink);
                        pubTitle.add(link);
                    }

                    document.add(pubTitle);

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
