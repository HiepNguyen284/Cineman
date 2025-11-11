package org.example.dao;

import org.example.model.User;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO extends DAO
{
    public User checkLogin(User user)
    {
        String sql = "SELECT * FROM tblUser WHERE username = ? AND password = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());

            ResultSet rs = ps.executeQuery();

            if (rs.next())
            {
                User u = new User(rs.getInt("id"), rs.getString("username"), rs.getString("fullname"),
                        rs.getString("role"));
                return u;
            }
        } catch (SQLException e)
        {
            throw new RuntimeException(e);
        }

        return null;
    }

    public boolean registerMember(User user)
    {
        String sql = "UPDATE tblUser SET  fullname = ?, email = ?, phone = ?, birth_date = ?, address = ? WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql))
        {
            ps.setString(1, user.getFullname());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setDate(4, user.getBirthDate());
            ps.setString(5, user.getAddress());
            ps.setInt(6, user.getId());

            int rowsUpdate = ps.executeUpdate();

            return rowsUpdate > 0;
        } catch (Exception ex)
        {
            throw new RuntimeException(ex);
        }
    }
}
