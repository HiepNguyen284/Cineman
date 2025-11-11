package org.example.dao;

import org.example.model.Invoice;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class InvoiceDAO extends DAO {
    public int createInvoice(Invoice invoice) {
        String sql = "INSERT INTO tblInvoice (total_amount, payment_method, invoice_date, employee_id) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setDouble(1, invoice.getTotalAmount());
            ps.setString(2, invoice.getPaymentMethod());
            ps.setTimestamp(3, new java.sql.Timestamp(invoice.getInvoiceDate().getTime()));
            ps.setInt(4, invoice.getEmployee() != null ? invoice.getEmployee().getId() : 1); // Default employee ID = 1
                                                                                             // nếu null

            int rowsAffected = ps.executeUpdate();
            if (rowsAffected > 0) {
                ResultSet generatedKeys = ps.getGeneratedKeys();
                if (generatedKeys.next()) {
                    return generatedKeys.getInt(1);
                }
            }
        } catch (Exception ex) {
            throw new RuntimeException(ex);
        }
        return -1;
    }
}
