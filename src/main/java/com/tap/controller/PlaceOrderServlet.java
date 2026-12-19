package com.tap.controller;

import java.io.IOException;

import com.tap.dao.OrderDao;
import com.tap.dao.OrderItemDao;
import com.tap.daoimpl.OrderDaoImpl;
import com.tap.daoimpl.OrderItemDaoImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.OrderItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private OrderDao orderDao;
    private OrderItemDao orderItemDao;

    @Override
    public void init() throws ServletException {
        orderDao = new OrderDaoImpl();
        orderItemDao = new OrderItemDaoImpl();

        System.out.println("PlaceOrderServlet initialized");
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Get cart from session
        Cart cart = (Cart) session.getAttribute("cart");

        // Check cart
        if (cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect(
                    request.getContextPath() + "/cart");
            return;
        }

        // Get delivery address
        String address = request.getParameter("address");

        // Get payment mode
        String paymentMode = request.getParameter("paymentMode");

        // Validate address
        if (address == null || address.trim().isEmpty()) {
            response.sendRedirect(
                    request.getContextPath() + "/checkout.jsp");
            return;
        }

        // Validate payment mode
        if (paymentMode == null || paymentMode.trim().isEmpty()) {
            response.sendRedirect(
                    request.getContextPath() + "/checkout.jsp");
            return;
        }

        /*
         * Temporary user ID.
         * Later we will get this from the logged-in user's session.
         */
        int userId = 1;

        /*
         * Currently orders table requires one restaurantId.
         * We take the restaurant ID from the first cart item.
         */
        int restaurantId =
                cart.getItems().get(0).getRestaurantId();

        // Create Order object
        Order order = new Order();

        order.setUserId(userId);
        order.setRestaurantId(restaurantId);
        order.setTotalAmount(cart.getTotal());
        order.setStatus("PLACED");
        order.setPaymentMode(paymentMode);
        order.setAddress(address);

        // Save order
        orderDao.addOrder(order);

        // Get generated order ID
        int orderId = order.getOrderId();

        // Check whether order was successfully created
        if (orderId <= 0) {
            response.sendRedirect(
                    request.getContextPath() + "/checkout.jsp");
            return;
        }

        // Save every cart item
        for (CartItem cartItem : cart.getItems()) {

            OrderItem orderItem = new OrderItem();

            orderItem.setOrderId(orderId);
            orderItem.setMenuId(cartItem.getMenuId());
            orderItem.setQuantity(cartItem.getQuantity());
            orderItem.setPrice(cartItem.getPrice());

            orderItemDao.addOrderItem(orderItem);
        }

        // Clear cart after successful order
        cart.clearCart();

        // Store order ID in session
        session.setAttribute("lastOrderId", orderId);

        // Go to success page
        response.sendRedirect(
                request.getContextPath() + "/order-success.jsp");
    }
}