package dao;
import java.sql.*;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/online_exam_db";
    private static final String USER = "root";
    private static final String PASSWORD = "root"; // ← your MySQL password

    public static Connection getConnection() throws SQLException {
        try { Class.forName("com.mysql.cj.jdbc.Driver"); }
        catch (ClassNotFoundException e) { throw new SQLException("Driver not found", e); }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}