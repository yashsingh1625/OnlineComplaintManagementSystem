package com.ocms.dao;

import com.ocms.model.ComplaintCategory;
import com.ocms.model.Organization;
import com.ocms.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class OrganizationDAO {
    public List<Organization> findAll() throws SQLException {
        String sql = "SELECT id, name, type FROM organizations ORDER BY name";
        List<Organization> organizations = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                Organization organization = new Organization();
                organization.setId(resultSet.getInt("id"));
                organization.setName(resultSet.getString("name"));
                organization.setType(resultSet.getString("type"));
                organizations.add(organization);
            }
        }

        return organizations;
    }

    public List<ComplaintCategory> findCategories() throws SQLException {
        String sql = "SELECT id, organization_id, name, response_time FROM complaint_categories ORDER BY organization_id, name";
        List<ComplaintCategory> categories = new ArrayList<>();

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                ComplaintCategory category = new ComplaintCategory();
                category.setId(resultSet.getInt("id"));
                category.setOrganizationId(resultSet.getInt("organization_id"));
                category.setName(resultSet.getString("name"));
                category.setResponseTime(resultSet.getString("response_time"));
                categories.add(category);
            }
        }

        return categories;
    }
}

