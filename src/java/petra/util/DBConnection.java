package petra.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL = "jdbc:derby://localhost:1527/petra";

    // Always connect as petra: Derby stores tables in a schema named after the user,
    // and schema.sql / seedData.sql are run as petra (tables live in schema PETRA).
    private static final String USER = "petra";
    private static final String PASSWORD = "petra";

    static {
        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Derby driver not found. Add derbyclient.jar to WEB-INF/lib.", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        try {
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (SQLException e) {
            throw new SQLException("Cannot connect to Derby at " + URL + " as user '" + USER
                    + "'. Is the Java DB server running, and was the database created with user petra / password petra? "
                    + "Cause: " + e.getMessage(), e.getSQLState(), e);
        }
    }
}
