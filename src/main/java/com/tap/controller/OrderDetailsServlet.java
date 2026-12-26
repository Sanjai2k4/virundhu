
package com.tap.controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.tap.dao.OrderDao;
import com.tap.dao.OrderItemDao;
import com.tap.dao.MenuDao;

import com.tap.daoimpl.OrderDaoImpl;
import com.tap.daoimpl.OrderItemDaoImpl;
import com.tap.daoimpl.MenuDaoImpl;

import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.Menu;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class OrderDetailsServlet extends HttpServlet {

    private OrderDao orderDao;
    private OrderItemDao orderItemDao;
    private MenuDao menuDao;

    @Override
    public void init() throws ServletException {

        orderDao = new OrderDaoImpl();
        orderItemDao = new OrderItemDaoImpl();
        menuDao = new MenuDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether the customer is logged in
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

        try {

            // Get order ID from the URL
            String orderIdParam =
                    request.getParameter("orderId");

            if (orderIdParam == null ||
                    !orderIdParam.matches("\\d+")) {

                response.sendRedirect(
                        request.getContextPath() + "/myOrders");
                return;
            }

            int orderId = Integer.parseInt(orderIdParam);

            // Retrieve the selected order
            Order order = orderDao.getOrder(orderId);

            if (order == null) {
                response.sendRedirect(
                        request.getContextPath() + "/myOrders");
                return;
            }

            // Verify that this order belongs to the logged-in user
            if (order.getUserId() != userId) {

                response.sendRedirect(
                        request.getContextPath() + "/myOrders");
                return;
            }

            // Retrieve ordered food items
            List<OrderItem> orderItems =
                    orderItemDao.getOrderItemsByOrder(orderId);

            // Retrieve menu details for each item
            Map<Integer, Menu> menuDetails = new HashMap<>();

            if (orderItems != null) {

                for (OrderItem item : orderItems) {

                    Menu menu =
                            menuDao.getMenu(item.getMenuId());

                    if (menu != null) {
                        menuDetails.put(item.getMenuId(), menu);
                    }
                }
            }

            // Send details to the JSP page
            request.setAttribute("order", order);
            request.setAttribute("orderItems", orderItems);
            request.setAttribute("menuDetails", menuDetails);

            // Open separate Order Details page
            request.getRequestDispatcher("/order-details.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath()
                    + "/myOrders?error=details");
        }
    }
}
