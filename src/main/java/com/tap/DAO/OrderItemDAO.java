package com.tap.DAO;

import java.util.List;
import com.tap.modules.OrderItem;

public interface OrderItemDAO {
    void addOrderItem(OrderItem item);
    void updateOrderItem(OrderItem item);
    void deleteOrderItem(int id);
    OrderItem getOrderItem(int id);
    List<OrderItem> getAllOrderItems();
}
