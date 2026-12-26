
package com.tap.dao;

import java.sql.SQLException;
import java.util.List;

import com.tap.model.Order;
import com.tap.model.OrderItem;

public interface OrderDao {

    void addOrder(Order order);

    // Save order and all order items in one transaction
    void addOrderWithItems(
            Order order,
            List<OrderItem> orderItems
    ) throws SQLException;

    Order getOrder(int orderId);

    List<Order> getAllOrders();

    List<Order> getOrdersByUser(int userId);

    List<Order> getOrdersByRestaurant(int restaurantId);

    // Update order status
    boolean updateOrderStatus(int orderId, String status)
            throws SQLException;

    void updateOrder(Order order);

    void deleteOrder(int orderId);
}
