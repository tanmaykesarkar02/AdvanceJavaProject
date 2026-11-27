package com.voting.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Centralized JDBC connection utility.
 * Update DB_USER / DB_PASSWORD to match your local MySQL Workbench credentials.
 * Requires mysql-connector-j (mysql-connector-j-8.x.x.jar) in WebContent/WEB-INF/lib
 */
public class DBConnection {

    private static final String DB_URL =
            "jdbc:mysql://localhost:3306/voting_system";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root"; // <-- change to your MySQL password

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL JDBC Driver not found. Add mysql-connector-j jar to WEB-INF/lib", e);
        }
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }
}
