//package com.tap.DAOimpl;
//
//import java.sql.*;
//import java.util.ArrayList;
//import java.util.List;
//
//import com.tap.DAO.OrderDAO;
//import com.tap.modules.Order;
//import com.tap.util.DBconnection;
//
//public class OrderDAOimpl implements OrderDAO {
//
//    private String INSERT = "INSERT INTO `order` (orderId, userId, restaurantId, orderDate, totalAmount, status, paymentMode) VALUES (?, ?, ?, ?, ?, ?, ?)";
//    private String UPDATE = "UPDATE `order` SET totalAmount=?, status=?, paymentMode=? WHERE orderId=?";
//    private String DELETE = "DELETE FROM `order` WHERE orderId=?";
//    private String GET_BY_ID = "SELECT * FROM `order` WHERE orderId=?";
//    private String GET_ALL = "SELECT * FROM `order`";
//
//    @Override
//    public int addOrder(Order order) {
//    	int res=0;
//    	int orderId=0;
//    	
//        try (Connection con = DBconnection.getConnection();
//             PreparedStatement pstmt = con.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS)) {
//
//            pstmt.setInt(1, order.getOrderId());
//            pstmt.setInt(2, order.getUserId());
//            pstmt.setInt(3, order.getRestaurantId());
//            pstmt.setTimestamp(4, order.getOrderDate());
//            pstmt.setDouble(5, order.getTotalAmount());
//            pstmt.setString(6, order.getStatus());
//            pstmt.setString(7, order.getPaymentMode());
//
//            res=pstmt.executeUpdate();
//            ResultSet set = pstmt.getGeneratedKeys();
//            while(set.next()) {
//            	orderId=set.getInt(1);
//            }
//
//            
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//        return orderId;
//    }
//
//    @Override
//    public void updateOrder(Order order) {
//        try (Connection con = DBconnection.getConnection();
//             PreparedStatement pstmt = con.prepareStatement(UPDATE)) {
//
//            pstmt.setDouble(1, order.getTotalAmount());
//            pstmt.setString(2, order.getStatus());
//            pstmt.setString(3, order.getPaymentMode());
//            pstmt.setInt(4, order.getOrderId());
//
//            pstmt.executeUpdate();
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//    }
//
//    @Override
//    public void deleteOrder(int id) {
//        try (Connection con = DBconnection.getConnection();
//             PreparedStatement pstmt = con.prepareStatement(DELETE)) {
//
//            pstmt.setInt(1, id);
//            pstmt.executeUpdate();
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//    }
//
//    @Override
//    public Order getOrder(int id) {
//        Order order = null;
//
//        try (Connection con = DBconnection.getConnection();
//             PreparedStatement pstmt = con.prepareStatement(GET_BY_ID)) {
//
//            pstmt.setInt(1, id);
//            ResultSet rs = pstmt.executeQuery();
//
//            if (rs.next()) {
//                order = new Order(
//                    rs.getInt("orderId"),
//                    rs.getInt("userId"),
//                    rs.getInt("restaurantId"),
//                    rs.getTimestamp("orderDate"),
//                    rs.getDouble("totalAmount"),
//                    rs.getString("status"),
//                    rs.getString("paymentMode")
//                );
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return order;
//    }
//
//    @Override
//    public List<Order> getAllOrders() {
//        List<Order> list = new ArrayList<>();
//
//        try (Connection con = DBconnection.getConnection();
//             PreparedStatement pstmt = con.prepareStatement(GET_ALL);
//             ResultSet rs = pstmt.executeQuery()) {
//
//            while (rs.next()) {
//                Order order = new Order(
//                    rs.getInt("orderId"),
//                    rs.getInt("userId"),
//                    rs.getInt("restaurantId"),
//                    rs.getTimestamp("orderDate"),
//                    rs.getDouble("totalAmount"),
//                    rs.getString("status"),
//                    rs.getString("paymentMode")
//                );
//                list.add(order);
//            }
//
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//
//        return list;
//    }
//}



package com.tap.DAOimpl;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderDAO;
import com.tap.modules.Order;
import com.tap.util.DBconnection;

public class OrderDAOimpl implements OrderDAO {

    // ✅ removed orderId (auto-increment in DB)
    private String INSERT = "INSERT INTO `order` (userId, restaurantId, orderDate, totalAmount, status, paymentMode) VALUES (?, ?, ?, ?, ?, ?)";
    private String UPDATE = "UPDATE `order` SET totalAmount=?, status=?, paymentMode=? WHERE orderId=?";
    private String DELETE = "DELETE FROM `order` WHERE orderId=?";
    private String GET_BY_ID = "SELECT * FROM `order` WHERE orderId=?";
    private String GET_ALL = "SELECT * FROM `order`";

    @Override
    public int addOrder(Order order) {
    	int orderId = 0;
    	
        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS)) {

            pstmt.setInt(1, order.getUserId());
            pstmt.setInt(2, order.getRestaurantId());
            pstmt.setTimestamp(3, order.getOrderDate());  // ✅ set timestamp
            pstmt.setDouble(4, order.getTotalAmount());
            pstmt.setString(5, order.getStatus());
            pstmt.setString(6, order.getPaymentMode());

            pstmt.executeUpdate();

            ResultSet set = pstmt.getGeneratedKeys();
            if (set.next()) {
            	orderId = set.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orderId;
    }

    @Override
    public void updateOrder(Order order) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(UPDATE)) {

            pstmt.setDouble(1, order.getTotalAmount());
            pstmt.setString(2, order.getStatus());
            pstmt.setString(3, order.getPaymentMode());
            pstmt.setInt(4, order.getOrderId());

            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteOrder(int id) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(DELETE)) {

            pstmt.setInt(1, id);
            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Order getOrder(int id) {
        Order order = null;

        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(GET_BY_ID)) {

            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                order = new Order(
                    rs.getInt("orderId"),
                    rs.getInt("userId"),
                    rs.getInt("restaurantId"),
                    rs.getTimestamp("orderDate"),
                    rs.getDouble("totalAmount"),
                    rs.getString("status"),
                    rs.getString("paymentMode")
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return order;
    }

    @Override
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();

        try (Connection con = DBconnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(GET_ALL);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                Order order = new Order(
                    rs.getInt("orderId"),
                    rs.getInt("userId"),
                    rs.getInt("restaurantId"),
                    rs.getTimestamp("orderDate"),
                    rs.getDouble("totalAmount"),
                    rs.getString("status"),
                    rs.getString("paymentMode")
                );
                list.add(order);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
}

