package com.tap.DAOimpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderItemDAO;
import com.tap.modules.OrderItem;
import com.tap.util.DBconnection;

public class OrderItemDAOimpl implements OrderItemDAO {

    private String INSERT = "INSERT INTO OrderItem (orderItemId, orderId, menuId, quantity, totalPrize) VALUES (?, ?, ?, ?, ?)";
    private String UPDATE = "UPDATE OrderItem SET quantity=?, totalPrize=? WHERE orderItemId=?";
    private String DELETE = "DELETE FROM OrderItem WHERE orderItemId=?";
    private String GET_BY_ID = "SELECT * FROM OrderItem WHERE orderItemId=?";
    private String GET_ALL = "SELECT * FROM OrderItem";

    @Override
    public void addOrderItem(OrderItem item) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(INSERT)) {

            pstmt.setInt(1, item.getOrderItemId());
            pstmt.setInt(2, item.getOrderId());
            pstmt.setInt(3, item.getMenuId());
            pstmt.setInt(4, item.getQuantity());
            pstmt.setDouble(5, item.getTotalPrize());

            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void updateOrderItem(OrderItem item) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(UPDATE)) {

            pstmt.setInt(1, item.getQuantity());
            pstmt.setDouble(2, item.getTotalPrize());
            pstmt.setInt(3, item.getOrderItemId());

            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteOrderItem(int id) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(DELETE)) {

            pstmt.setInt(1, id);
            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public OrderItem getOrderItem(int id) {
        OrderItem item = null;

        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(GET_BY_ID)) {

            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                item = new OrderItem(
                    rs.getInt("orderItemId"),
                    rs.getInt("orderId"),
                    rs.getInt("menuId"),
                    rs.getInt("quantity"),
                    rs.getDouble("totalPrize")
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return item;
    }

    @Override
    public List<OrderItem> getAllOrderItems() {
        List<OrderItem> list = new ArrayList<>();

        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(GET_ALL);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                OrderItem item = new OrderItem(
                    rs.getInt("orderItemId"),
                    rs.getInt("orderId"),
                    rs.getInt("menuId"),
                    rs.getInt("quantity"),
                    rs.getDouble("totalPrize")
                );
                list.add(item);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
}
