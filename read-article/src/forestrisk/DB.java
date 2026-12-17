package forestrisk;

import java.sql.*;

public final class DB {
    private DB() {}

    public static Connection getConnection() throws SQLException {
        if (Boolean.getBoolean("forestrisk.demo")) {
            return DriverManager.getConnection("jdbc:h2:mem:fr;MODE=MySQL;DB_CLOSE_DELAY=-1", "sa", "");
        }
        String url = System.getenv("FR_DB_URL");
        if (url == null || !url.startsWith("jdbc:mysql:")) {
            throw new SQLException("Set FR_DB_URL to a MySQL JDBC URL.");
        }
        return DriverManager.getConnection(url, System.getenv("FR_DB_USER"), System.getenv("FR_DB_PASSWORD"));
    }
}
