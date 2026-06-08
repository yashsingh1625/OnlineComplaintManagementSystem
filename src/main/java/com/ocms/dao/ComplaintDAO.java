package com.ocms.dao;

import com.ocms.model.Complaint;
import com.ocms.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class ComplaintDAO {
    public boolean createComplaint(Complaint complaint) throws SQLException {
        String sql = "INSERT INTO complaints (complaint_code, user_id, organization_id, category_id, title, description, location, contact_method, status, priority) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, complaint.getComplaintCode());
            statement.setInt(2, complaint.getUserId());
            statement.setInt(3, complaint.getOrganizationId());
            statement.setInt(4, complaint.getCategoryId());
            statement.setString(5, complaint.getTitle());
            statement.setString(6, complaint.getDescription());
            statement.setString(7, complaint.getLocation());
            statement.setString(8, complaint.getContactMethod());
            statement.setString(9, "SUBMITTED");
            statement.setString(10, complaint.getPriority());
            return statement.executeUpdate() > 0;
        }
    }

    public Complaint findByCode(String complaintCode) throws SQLException {
        String sql = baseSelect() + " WHERE c.complaint_code = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, complaintCode);

            try (ResultSet resultSet = statement.executeQuery()) {
                if (!resultSet.next()) {
                    return null;
                }
                return mapComplaint(resultSet);
            }
        }
    }

    public List<Complaint> findByUserId(int userId) throws SQLException {
        String sql = baseSelect() + " WHERE c.user_id = ? ORDER BY c.created_at DESC";
        List<Complaint> complaints = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, userId);

            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    complaints.add(mapComplaint(resultSet));
                }
            }
        }

        return complaints;
    }

    public List<Complaint> findAssignedTo(int staffId) throws SQLException {
        String sql = baseSelect() + " WHERE c.assigned_to = ? ORDER BY c.created_at DESC";
        List<Complaint> complaints = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, staffId);

            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    complaints.add(mapComplaint(resultSet));
                }
            }
        }

        return complaints;
    }

    public List<Complaint> findAll(String status, String organizationId) throws SQLException {
        StringBuilder sql = new StringBuilder(baseSelect() + " WHERE 1 = 1");
        List<String> filters = new ArrayList<>();

        if (status != null && !status.isBlank()) {
            sql.append(" AND c.status = ?");
            filters.add(status);
        }

        if (organizationId != null && !organizationId.isBlank()) {
            sql.append(" AND c.organization_id = ?");
            filters.add(organizationId);
        }

        sql.append(" ORDER BY c.created_at DESC");
        List<Complaint> complaints = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql.toString())) {
            for (int index = 0; index < filters.size(); index++) {
                statement.setString(index + 1, filters.get(index));
            }

            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    complaints.add(mapComplaint(resultSet));
                }
            }
        }

        return complaints;
    }

    public boolean updateAdminAction(int complaintId, String status, int assignedTo, String adminRemark, String resolutionNote) throws SQLException {
        String sql = "UPDATE complaints SET status = ?, assigned_to = NULLIF(?, 0), admin_remark = ?, resolution_note = ? WHERE id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, status);
            statement.setInt(2, assignedTo);
            statement.setString(3, adminRemark);
            statement.setString(4, resolutionNote);
            statement.setInt(5, complaintId);
            return statement.executeUpdate() > 0;
        }
    }

    public boolean updateWorkerAction(int complaintId, int staffId, String status, String resolutionNote) throws SQLException {
        String sql = "UPDATE complaints SET status = ?, resolution_note = ? WHERE id = ? AND assigned_to = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, status);
            statement.setString(2, resolutionNote);
            statement.setInt(3, complaintId);
            statement.setInt(4, staffId);
            return statement.executeUpdate() > 0;
        }
    }

    public int countByStatus(String status) throws SQLException {
        String sql = "SELECT COUNT(*) FROM complaints WHERE status = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, status);

            try (ResultSet resultSet = statement.executeQuery()) {
                resultSet.next();
                return resultSet.getInt(1);
            }
        }
    }

    public Complaint findById(int id) throws SQLException {
        String sql = baseSelect() + " WHERE c.id = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);

            try (ResultSet resultSet = statement.executeQuery()) {
                if (!resultSet.next()) {
                    return null;
                }
                return mapComplaint(resultSet);
            }
        }
    }

    private Complaint mapComplaint(ResultSet resultSet) throws SQLException {
        Complaint complaint = new Complaint();
        complaint.setId(resultSet.getInt("id"));
        complaint.setComplaintCode(resultSet.getString("complaint_code"));
        complaint.setUserId(resultSet.getInt("user_id"));
        complaint.setOrganizationId(resultSet.getInt("organization_id"));
        complaint.setCategoryId(resultSet.getInt("category_id"));
        complaint.setAssignedTo(resultSet.getInt("assigned_to"));
        complaint.setUserName(resultSet.getString("user_name"));
        complaint.setOrganizationName(resultSet.getString("organization_name"));
        complaint.setCategory(resultSet.getString("category_name"));
        complaint.setAssignedToName(resultSet.getString("assigned_to_name"));
        complaint.setTitle(resultSet.getString("title"));
        complaint.setDescription(resultSet.getString("description"));
        complaint.setLocation(resultSet.getString("location"));
        complaint.setContactMethod(resultSet.getString("contact_method"));
        complaint.setStatus(resultSet.getString("status"));
        complaint.setPriority(resultSet.getString("priority"));
        complaint.setAdminRemark(resultSet.getString("admin_remark"));
        complaint.setResolutionNote(resultSet.getString("resolution_note"));
        complaint.setCreatedAt(resultSet.getObject("created_at", LocalDateTime.class));
        return complaint;
    }

    private String baseSelect() {
        return "SELECT c.id, c.complaint_code, c.user_id, c.organization_id, c.category_id, c.assigned_to, " +
                "c.title, c.description, c.location, c.contact_method, c.status, c.priority, c.admin_remark, c.resolution_note, c.created_at, " +
                "u.name AS user_name, o.name AS organization_name, cc.name AS category_name, staff.name AS assigned_to_name " +
                "FROM complaints c " +
                "JOIN users u ON c.user_id = u.id " +
                "JOIN organizations o ON c.organization_id = o.id " +
                "LEFT JOIN complaint_categories cc ON c.category_id = cc.id " +
                "LEFT JOIN users staff ON c.assigned_to = staff.id";
    }
}
