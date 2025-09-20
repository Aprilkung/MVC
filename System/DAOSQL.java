package System;

import java.sql.*;

public class DAOSQL {
    private Connection con;

    public DAOSQL(String dbPath) throws Exception {
        con = DriverManager.getConnection("jdbc:sqlite:" + dbPath);
    }

    public Connection getConnection() {
        return con;
    }
}
