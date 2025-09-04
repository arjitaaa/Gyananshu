import java.sql.Connection;
import java.sql.DriverManager;

public class TestConnection {
    public static void main(String[] args) {
        String dbURL = "jdbc:mysql://localhost:3306/gyananshu_java?useSSL=false&serverTimezone=UTC";
        String dbUser = "root";
        String dbPass = "dixi9113t";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
            System.out.println("Connection successful!");
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
