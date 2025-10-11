package com.tap.DAOimpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.modules.Restaurant;
import com.tap.util.DBconnection;

public class RestaurantDAOimpl implements RestaurantDAO {

    private String INSERT = "INSERT INTO restaurant (restaurantId, name, address, phone, rating, cuisineType, isActive, eta, adminUserId, imagePath) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    private String UPDATE = "UPDATE restaurant SET name=?, address=?, phone=?, rating=?, cuisineType=?, isActive=?, eta=?, adminUserId=?, imagePath=? WHERE restaurantId=?";
    private String DELETE = "DELETE FROM restaurant WHERE restaurantId=?";
    private String GET_ONE = "SELECT * FROM restaurant WHERE restaurantId=?";
    private String GET_ALL = "SELECT * FROM restaurant";

    @Override
    public void addRestaurant(Restaurant restaurant) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT)) {
            ps.setInt(1, restaurant.getRestaurantId());
            ps.setString(2, restaurant.getName());
            ps.setString(3, restaurant.getAddress());
            ps.setString(4, restaurant.getPhone());
            ps.setDouble(5, restaurant.getRating());
            ps.setString(6, restaurant.getCuisineType());
            ps.setBoolean(7, restaurant.isActive());
            ps.setInt(8, restaurant.getEta());
            ps.setInt(9, restaurant.getAdminUserId());
            ps.setString(10, restaurant.getImagePath());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void updateRestaurant(Restaurant restaurant) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE)) {
            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getAddress());
            ps.setString(3, restaurant.getPhone());
            ps.setDouble(4, restaurant.getRating());
            ps.setString(5, restaurant.getCuisineType());
            ps.setBoolean(6, restaurant.isActive());
            ps.setInt(7, restaurant.getEta());
            ps.setInt(8, restaurant.getAdminUserId());
            ps.setString(9, restaurant.getImagePath());
            ps.setInt(10, restaurant.getRestaurantId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteRestaurant(int id) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Restaurant getRestaurant(int id) {
        Restaurant res = null;
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_ONE)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                res = new Restaurant(
                    rs.getInt("restaurantId"),
                    rs.getString("name"),
                    rs.getString("address"),
                    rs.getString("phone"),
                    rs.getDouble("rating"),
                    rs.getString("cuisineType"),
                    rs.getBoolean("isActive"),
                    rs.getInt("eta"),
                    rs.getInt("adminUserId"),
                    rs.getString("imagePath")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return res;
    }

    @Override
    public List<Restaurant> getAllRestaurants() {
        List<Restaurant> list = new ArrayList<>();
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_ALL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Restaurant res = new Restaurant(
                    rs.getInt("restaurantId"),
                    rs.getString("name"),
                    rs.getString("address"),
                    rs.getString("phone"),
                    rs.getDouble("rating"),
                    rs.getString("cuisineType"),
                    rs.getBoolean("isActive"),
                    rs.getInt("eta"),
                    rs.getInt("adminUserId"),
                    rs.getString("imagePath")
                );
                list.add(res);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    
    public List<Restaurant> searchRestaurants(String keyword) {
        List<Restaurant> list = new ArrayList<>();
        String sql = "SELECT * FROM restaurant WHERE name LIKE ? OR cuisineType LIKE ?";

        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            String searchPattern = "%" + keyword + "%";
            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Restaurant res = new Restaurant(
                        rs.getInt("restaurantId"),
                        rs.getString("name"),
                        rs.getString("address"),
                        rs.getString("phone"),
                        rs.getDouble("rating"),
                        rs.getString("cuisineType"),
                        rs.getBoolean("isActive"),
                        rs.getInt("eta"),
                        rs.getInt("adminUserId"),
                        rs.getString("imagePath")
                    );
                    list.add(res);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

}
