package org.example.dao;

import org.example.model.ScheduleScreening;
import org.example.model.Seat;
import org.example.model.Ticket;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

public class TicketDAO extends DAO
{
    public ArrayList<Ticket> getListTicketByScheduleId(int scheduleId)
    {
        ArrayList<Ticket> tickets = new ArrayList<>();
        String sql = "SELECT t.*, se.seat_row, se.seat_number, se.seat_type FROM tblTicket t JOIN tblSeat se ON se.id = t.seat_id WHERE t.schedule_screening_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setInt(1, scheduleId);
            ResultSet rs = ps.executeQuery();
            while (rs.next())
            {
                // Tạo seat với thông tin đầy đủ
                Seat seat = new Seat(rs.getInt("seat_id"), rs.getString("seat_row"), rs.getInt("seat_number"),
                        rs.getString("seat_type"));
                Ticket ticket = new Ticket(seat);
                ticket.setId(rs.getInt("id"));
                ticket.setPrice(rs.getDouble("price"));
                tickets.add(ticket);
            }
        } catch (Exception ex)
        {
            throw new RuntimeException(ex);
        }

        return tickets;
    }

    public int createTicket(Ticket ticket, int invoiceId) {
        String sql = "INSERT INTO tblTicket (schedule_screening_id, seat_id, price, booking_time, invoice_id) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, ticket.getScheduleScreening().getId());
            ps.setInt(2, ticket.getSeat().getId());
            ps.setDouble(3, ticket.getPrice());
            ps.setTimestamp(4, new java.sql.Timestamp(ticket.getBookingTime().getTime()));
            ps.setInt(5, invoiceId);

            int rowsAffected = ps.executeUpdate();
            if (rowsAffected > 0)
            {
                ResultSet generatedKeys = ps.getGeneratedKeys();
                if (generatedKeys.next())
                {
                    return generatedKeys.getInt(1);
                }
            }
        } catch (Exception ex)
        {
            throw new RuntimeException(ex);
        }
        return -1;
    }
}
