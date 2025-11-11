package org.example.dao;

import org.example.model.Movie;
import org.example.model.Room;
import org.example.model.ScheduleScreening;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Date;

public class ScheduleScreeningDAO extends DAO {
    public ArrayList<ScheduleScreening> getListScheduleScreeningByMovieId(int movieId) {
        ArrayList<ScheduleScreening> scheduleScreenings = new ArrayList<>();
        String sql = "SELECT * FROM tblScheduleScreening s JOIN tblMovie m ON m.id = s.movie_id JOIN tblRoom r ON r.id = s.room_id WHERE s.movie_id = ? AND s.screening_date >= CURDATE() ORDER BY s.screening_date, s.start_time";
        try(PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                int id = rs.getInt("id");
                Movie movie = new Movie(rs.getInt("movie_id"), rs.getString("title"), rs.getString("genre"), rs.getShort("duration"));
                Room room = new Room(rs.getInt("room_id"), rs.getString("name"), rs.getInt("total_seats"));
                Date scheduleDate = rs.getDate("screening_date");
                String startTime = rs.getString("start_time");
                String endTime = rs.getString("end_time");
                double ticketPrice = rs.getDouble("ticket_price");
                int availableSeats = rs.getInt("available_seats");
                ScheduleScreening scheduleScreening = new ScheduleScreening(id, movie, room, scheduleDate, startTime, endTime, ticketPrice, availableSeats);
                scheduleScreenings.add(scheduleScreening);
            }
        } catch (Exception ex) {
            throw new RuntimeException(ex);
        }
        return scheduleScreenings;
    }
}
