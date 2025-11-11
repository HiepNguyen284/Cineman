package org.example.dao;

import org.example.util.DBConnection;

import java.sql.Connection;

public class DAO {
    protected Connection conn;

    public DAO() {
        try {
            conn = DBConnection.getConnection();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
