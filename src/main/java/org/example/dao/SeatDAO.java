package org.example.dao;

import org.example.model.Seat;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class SeatDAO extends DAO
{
    public ArrayList<Seat> getListSeatByRoomId(int roomId)
    {
        ArrayList<Seat> seats = new ArrayList<>();
        String sql = "SELECT * FROM tblSeat WHERE room_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setInt(1, roomId);
            ResultSet rs = ps.executeQuery();
            while (rs.next())
            {
                Seat seat = new Seat(rs.getInt("id"), rs.getString("seat_row"), rs.getInt("seat_number"),
                        rs.getString("seat_type"));
                seats.add(seat);
            }
        } catch (Exception ex)
        {
            throw new RuntimeException(ex);
        }

        return seats;
    }

    public Seat getSeatById(int seatId) {
        String sql = "SELECT * FROM tblSeat WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, seatId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Seat(rs.getInt("id"), rs.getString("seat_row"), rs.getInt("seat_number"),
                        rs.getString("seat_type"));
            }
        } catch (Exception ex) {
            throw new RuntimeException(ex);
        }
        return null;
    }
}
