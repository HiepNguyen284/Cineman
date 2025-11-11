package org.example.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection
{
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/Cineman";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = "hiep2804";

    public static Connection getConnection() throws SQLException
    {
        try
        {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
        } catch (ClassNotFoundException e)
        {
            throw new SQLException("Không tìm thấy driver JDBC!", e);
        }
    }
}