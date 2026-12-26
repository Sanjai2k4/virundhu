
package com.tap.controller;

import java.io.IOException;
import java.util.LinkedHashMap;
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
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orderSuccess")
public class OrderSuccessServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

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
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether the session exists
        if (session == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        // Get the currently logged-in user
        User loggedInUser =
                (User) session.getAttribute("loggedInUser");

        // Check whether the user is logged in
        if (loggedInUser == null
                || loggedInUser.getUserId() <= 0) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        int loggedInUserId = loggedInUser.getUserId();

        // Get the last order ID from the session
        Integer orderId =
                (Integer) session.getAttribute("lastOrderId");

        if (orderId == null || orderId <= 0) {

            response.sendRedirect(
                    request.getContextPath() + "/restaurant");
            return;
        }

        // Retrieve order information
        Order order = orderDao.getOrder(orderId);

        if (order == null) {

            response.sendRedirect(
                    request.getContextPath() + "/restaurant");
            return;
        }

        // IMPORTANT: Verify that this order belongs to the logged-in user
        if (order.getUserId() != loggedInUserId) {

            response.sendRedirect(
                    request.getContextPath() + "/restaurant");
            return;
        }

        // Retrieve purchased items
        List<OrderItem> orderItems =
                orderItemDao.getOrderItemsByOrder(orderId);

        // Retrieve menu details for each purchased item
        Map<Integer, Menu> menuDetails =
                new LinkedHashMap<>();

        for (OrderItem item : orderItems) {

            Menu menu = menuDao.getMenu(item.getMenuId());

            if (menu != null) {

                menuDetails.put(item.getMenuId(), menu);
            }
        }

        // Send information to JSP
        request.setAttribute("order", order);
        request.setAttribute("orderItems", orderItems);
        request.setAttribute("menuDetails", menuDetails);

        request.getRequestDispatcher(
                "/order-success.jsp").forward(request, response);
    }
}
