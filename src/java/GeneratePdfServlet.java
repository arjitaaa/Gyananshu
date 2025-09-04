import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Paragraph;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.ByteArrayOutputStream;
import java.io.IOException;

@WebServlet("/GeneratePdf")
public class GeneratePdfServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Set the response content type to application/pdf
        response.setContentType("application/pdf");

        // Set the file name for the PDF in the response header
        response.setHeader("Content-Disposition", "attachment; filename=sample.pdf");

        // Create a ByteArrayOutputStream to hold the PDF content in memory
        ByteArrayOutputStream baos = new ByteArrayOutputStream();

        try {
            // Create a PdfWriter that writes to the ByteArrayOutputStream
            PdfWriter writer = new PdfWriter(baos);

            // Create a PdfDocument object
            PdfDocument pdfDocument = new PdfDocument(writer);

            // Create a Document object (used to add content)
            Document document = new Document(pdfDocument);

            // Add a simple paragraph to the document
            document.add(new Paragraph("Hello, this is a test PDF created using iText 7!"));

            // Add more content if needed
            document.add(new Paragraph("This is a second paragraph in the PDF."));
            document.add(new Paragraph("You can add more dynamic content here!"));

            // Close the document to complete the PDF
            document.close();
  
            // Write the content of ByteArrayOutputStream to the response's output stream
            response.getOutputStream().write(baos.toByteArray());

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Error generating PDF: " + e.getMessage());
        }
    }
}
