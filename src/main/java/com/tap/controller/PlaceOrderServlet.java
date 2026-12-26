
package com.tap.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.OrderDao;
import com.tap.daoimpl.OrderDaoImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.User;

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

    @Override
    public void init() throws ServletException {

        orderDao = new OrderDaoImpl();

        System.out.println("PlaceOrderServlet initialized");
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String contextPath = request.getContextPath();

        // STEP 1: Check existing session
        HttpSession session = request.getSession(false);

        if (session == null) {

            response.sendRedirect(
                contextPath + "/login.jsp?error=loginRequired"
            );

            return;
        }

        // STEP 2: Verify logged-in user
        Object userObject = session.getAttribute("loggedInUser");

        if (!(userObject instanceof User)) {

            response.sendRedirect(
                contextPath + "/login.jsp?error=loginRequired"
            );

            return;
        }

        User loggedInUser = (User) userObject;

        if (loggedInUser.getUserId() <= 0) {

            response.sendRedirect(
                contextPath + "/login.jsp?error=loginRequired"
            );

            return;
        }

        int userId = loggedInUser.getUserId();

        // STEP 3: Get cart
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems() == null
                || cart.getItems().isEmpty()) {

            response.sendRedirect(contextPath + "/cart");

            return;
        }

        // STEP 4: Get delivery address
        String address = request.getParameter("address");

        if (address == null || address.trim().isEmpty()) {

            response.sendRedirect(
                contextPath + "/checkout.jsp?error=invalidAddress"
            );

            return;
        }

        address = address.trim();

        // STEP 5: Get payment mode
        String paymentMode = request.getParameter("paymentMode");

        if (paymentMode == null ||
                !(paymentMode.equals("Cash on Delivery")
                || paymentMode.equals("Online"))) {

            response.sendRedirect(
                contextPath + "/checkout.jsp?error=invalidPaymentMode"
            );

            return;
        }

        // STEP 6: Get restaurant ID
        int restaurantId =
                cart.getItems().get(0).getRestaurantId();

        // STEP 7: Create order
        Order order = new Order();

        order.setUserId(userId);
        order.setRestaurantId(restaurantId);
        order.setTotalAmount(cart.getTotal());
        order.setStatus("PLACED");
        order.setPaymentMode(paymentMode);
        order.setAddress(address);

        // STEP 8: Prepare order items
        List<OrderItem> orderItems = new ArrayList<>();

        for (CartItem cartItem : cart.getItems()) {

            OrderItem orderItem = new OrderItem();

            orderItem.setMenuId(cartItem.getMenuId());
            orderItem.setQuantity(cartItem.getQuantity());
            orderItem.setPrice(cartItem.getPrice());

            orderItems.add(orderItem);
        }

        // STEP 9: Save order
        try {

            orderDao.addOrderWithItems(order, orderItems);

            int orderId = order.getOrderId();

            if (orderId <= 0) {

                throw new SQLException(
                    "Order ID was not generated."
                );
            }

            // STEP 10: Clear cart after successful order
            cart.clearCart();

            // STEP 11: Store order ID
            session.setAttribute("lastOrderId", orderId);

            // STEP 12: Redirect
            response.sendRedirect(
                contextPath + "/orderSuccess"
            );

        } catch (SQLException e) {

            e.printStackTrace();

            session.setAttribute(
                "orderError",
                "Unable to place your order. Please try again."
            );

            response.sendRedirect(
                contextPath + "/checkout.jsp?error=orderFailed"
            );
        }
    }
}
