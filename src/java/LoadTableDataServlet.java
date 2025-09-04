
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.json.JSONArray;
import org.json.JSONObject;

@WebServlet("/LoadTableDataServlet")
public class LoadTableDataServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:mysql://localhost:3306/gyananshu_java?serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "dixi9113t";

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String tableName = request.getParameter("table");
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        JSONObject result = new JSONObject();
        JSONArray data = new JSONArray();
        JSONArray columns = new JSONArray();

        if (tableName == null || tableName.isEmpty()) {
            result.put("columns", columns);
            result.put("data", data);
            out.print(result.toString());
            return;
        }

        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
            // Get columns in order
            String colQuery = "SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS " +
                    "WHERE TABLE_SCHEMA = 'gyananshu_java' AND TABLE_NAME = ? ORDER BY ORDINAL_POSITION";
            PreparedStatement colStmt = conn.prepareStatement(colQuery);
            colStmt.setString(1, tableName);
            ResultSet colRs = colStmt.executeQuery();

            List<String> colList = new ArrayList<>();
            while (colRs.next()) {
                String col = colRs.getString("COLUMN_NAME");
                if (!col.equalsIgnoreCase("certificate") && !col.equalsIgnoreCase("f_photo") && !col.equalsIgnoreCase("f_password")) {
                    columns.put(col);
                    colList.add(col);
                }
            }

            if (colList.isEmpty()) {
                result.put("columns", columns);
                result.put("data", data);
                out.print(result.toString());
                return;
            }

            String selectQuery = "SELECT " + String.join(", ", colList) + " FROM " + tableName;
            PreparedStatement stmt = conn.prepareStatement(selectQuery);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                JSONObject row = new JSONObject();
                for (String col : colList) {
                    row.put(col, rs.getString(col));
                }
                data.put(row);
            }

            result.put("columns", columns);
            result.put("data", data);

        } catch (Exception e) {
            e.printStackTrace();
        }

        out.print(result.toString());
    }
}
