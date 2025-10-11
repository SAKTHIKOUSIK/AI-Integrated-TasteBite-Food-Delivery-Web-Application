package com.tap.DAOimpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.MenuDAO;
import com.tap.modules.Menu;
import com.tap.util.DBconnection;

public class MenuDAOimpl implements MenuDAO {

    private String INSERT = "INSERT INTO menu (menuId, restaurantId, itemName, description, price, ratings, isAvailable, imagePath) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
    private String UPDATE = "UPDATE menu SET restaurantId=?, itemName=?, description=?, price=?, ratings=?, isAvailable=?, imagePath=? WHERE menuId=?";
    private String DELETE = "DELETE FROM menu WHERE menuId=?";
    private String GET_ONE = "SELECT * FROM menu WHERE menuId=?";
    private String GET_ALL = "SELECT * FROM menu";
    private String GET_BY_RESTAURANT = "SELECT * FROM menu WHERE restaurantId=?";

    @Override
    public void addMenu(Menu menu) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT)) {
            ps.setInt(1, menu.getMenuId());
            ps.setInt(2, menu.getRestaurantId());
            ps.setString(3, menu.getItemName());
            ps.setString(4, menu.getDescription());
            ps.setDouble(5, menu.getPrice());
            ps.setDouble(6, menu.getRatings());
            ps.setBoolean(7, menu.isAvailable());
            ps.setString(8, menu.getImagePath());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void updateMenu(Menu menu) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE)) {
            ps.setInt(1, menu.getRestaurantId());
            ps.setString(2, menu.getItemName());
            ps.setString(3, menu.getDescription());
            ps.setDouble(4, menu.getPrice());
            ps.setDouble(5, menu.getRatings());
            ps.setBoolean(6, menu.isAvailable());
            ps.setString(7, menu.getImagePath());
            ps.setInt(8, menu.getMenuId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteMenu(int id) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Menu getMenu(int id) {
        Menu menu = null;
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_ONE)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                menu = new Menu(
                        rs.getInt("menuId"),
                        rs.getInt("restaurantId"),
                        rs.getString("itemName"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getDouble("ratings"),
                        rs.getBoolean("isAvailable"),
                        rs.getString("imagePath")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return menu;
    }

    @Override
    public List<Menu> getAllMenus() {
        List<Menu> list = new ArrayList<>();
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_ALL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Menu menu = new Menu(
                        rs.getInt("menuId"),
                        rs.getInt("restaurantId"),
                        rs.getString("itemName"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getDouble("ratings"),
                        rs.getBoolean("isAvailable"),
                        rs.getString("imagePath")
                );
                list.add(menu);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<Menu> getAllMenuByRestaurant(int restaurantId) {
        List<Menu> list = new ArrayList<>();
        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_BY_RESTAURANT)) {
            ps.setInt(1, restaurantId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Menu menu = new Menu(
                        rs.getInt("menuId"),
                        rs.getInt("restaurantId"),
                        rs.getString("itemName"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getDouble("ratings"),
                        rs.getBoolean("isAvailable"),
                        rs.getString("imagePath")
                );
                list.add(menu);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
