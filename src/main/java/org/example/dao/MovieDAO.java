package org.example.dao;

import org.example.model.Movie;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class MovieDAO extends DAO {
    public ArrayList<Movie> getListMovie() {
        ArrayList<Movie> movies = new ArrayList<>();
        String sql = "SELECT * FROM tblMovie";
        try(PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                int id = rs.getInt("id");
                String title = rs.getString("title");
                String genre = rs.getString("genre");
                int duration = rs.getInt("duration");
                movies.add(new Movie(id, title, genre, duration));
            }
        } catch(Exception ex) {
            throw new RuntimeException(ex);
        }

        return movies;
    }

    public ArrayList<Movie> searchMovieByTitle(String movieTitle) {
        ArrayList<Movie> movies = new ArrayList<>();
        String sql = "SELECT * FROM tblMovie WHERE title LIKE ?";
        try(PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + movieTitle + "%");
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                int id = rs.getInt("id");
                String title = rs.getString("title");
                String genre = rs.getString("genre");
                int duration = rs.getInt("duration");
                movies.add(new Movie(id, title, genre, duration));
            }
        } catch(Exception ex) {
            throw new RuntimeException(ex);
        }

        return movies;
    }
}
