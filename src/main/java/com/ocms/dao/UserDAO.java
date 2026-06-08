package com.ocms.dao;

import com.ocms.model.User;
import com.ocms.util.DBConnection;
import com.ocms.util.PasswordUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {
    public boolean register(User user) throws SQLException {
        String sql = "INSERT INTO users (organization_id, name, email, password, role) VALUES (?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, user.getOrganizationId());
            statement.setString(2, user.getName());
            statement.setString(3, user.getEmail());
            statement.setString(4, PasswordUtil.hashPassword(user.getPassword()));
            statement.setString(5, user.getRole());
            return statement.executeUpdate() > 0;
        }
    }

    public User login(String email, String password) throws SQLException {
        String sql = "SELECT id, organization_id, name, email, role FROM users WHERE email = ? AND password = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, email);
            statement.setString(2, PasswordUtil.hashPassword(password));

            try (ResultSet resultSet = statement.executeQuery()) {
                if (!resultSet.next()) {
                    return null;
                }

                User user = new User();
                user.setId(resultSet.getInt("id"));
                user.setOrganizationId(resultSet.getInt("organization_id"));
                user.setName(resultSet.getString("name"));
                user.setEmail(resultSet.getString("email"));
                user.setRole(resultSet.getString("role"));
                return user;
            }
        }
    }

    public User login(String email, String password, String role) throws SQLException {
        String sql = "SELECT id, organization_id, name, email, role FROM users WHERE email = ? AND password = ? AND role = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, email);
            statement.setString(2, PasswordUtil.hashPassword(password));
            statement.setString(3, role);

            try (ResultSet resultSet = statement.executeQuery()) {
                if (!resultSet.next()) {
                    return null;
                }

                User user = new User();
                user.setId(resultSet.getInt("id"));
                user.setOrganizationId(resultSet.getInt("organization_id"));
                user.setName(resultSet.getString("name"));
                user.setEmail(resultSet.getString("email"));
                user.setRole(resultSet.getString("role"));
                return user;
            }
        }
    }

    public List<User> findStaffUsers() throws SQLException {
        String sql = "SELECT id, organization_id, name, email, role FROM users WHERE role IN ('STAFF', 'ADMIN') ORDER BY organization_id, name";
        List<User> users = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                User user = new User();
                user.setId(resultSet.getInt("id"));
                user.setOrganizationId(resultSet.getInt("organization_id"));
                user.setName(resultSet.getString("name"));
                user.setEmail(resultSet.getString("email"));
                user.setRole(resultSet.getString("role"));
                users.add(user);
            }
        }

        return users;
    }

    public List<User> findAllUsers() throws SQLException {
        String sql = "SELECT id, organization_id, name, email, role FROM users ORDER BY role, name";
        List<User> users = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                User user = new User();
                user.setId(resultSet.getInt("id"));
                user.setOrganizationId(resultSet.getInt("organization_id"));
                user.setName(resultSet.getString("name"));
                user.setEmail(resultSet.getString("email"));
                user.setRole(resultSet.getString("role"));
                users.add(user);
            }
        }

        return users;
    }

    public int countByRole(String role) throws SQLException {
        String sql = "SELECT COUNT(*) FROM users WHERE role = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, role);
            try (ResultSet resultSet = statement.executeQuery()) {
                resultSet.next();
                return resultSet.getInt(1);
            }
        }
    }
}
