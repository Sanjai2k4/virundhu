
package com.tap.controller;

import java.io.IOException;

import com.tap.dao.OrderDao;
import com.tap.daoimpl.OrderDaoImpl;
import com.tap.model.Order;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class OrderTrackingServlet extends HttpServlet {

    private OrderDao orderDao;

    @Override
    public void init() throws ServletException {
        orderDao = new OrderDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check login
        if (session == null ||
                session.getAttribute("loggedInUser") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        User loggedInUser =
                (User) session.getAttribute("loggedInUser");

        int userId = loggedInUser.getUserId();

        if (userId <= 0) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        // Get order ID
        String orderIdValue = request.getParameter("orderId");

        if (orderIdValue == null ||
                !orderIdValue.matches("\\d+")) {

            response.sendRedirect(
                    request.getContextPath() + "/myOrders");
            return;
        }

        try {
            int orderId = Integer.parseInt(orderIdValue);

            // Fetch order
            Order order = orderDao.getOrder(orderId);

            if (order == null || order.getUserId() != userId) {

                response.sendRedirect(
                        request.getContextPath() + "/myOrders");
                return;
            }

            // Send order to tracking page
            request.setAttribute("order", order);

            request.getRequestDispatcher("/order-tracking.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath() + "/myOrders");
        }
    }
}
