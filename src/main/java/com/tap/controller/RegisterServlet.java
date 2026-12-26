
package com.tap.controller;

import java.io.IOException;

import com.tap.dao.UserDao;
import com.tap.daoimpl.UserDaoImpl;
import com.tap.model.User;
import com.tap.util.PasswordUtil;

import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

//@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDao userDao;

    @Override
    public void init() throws ServletException {
        userDao = new UserDaoImpl();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // Validate required fields
        if (username == null || username.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() + "/signup.jsp?error=empty");
            return;
        }

        username = username.trim();
        email = email.trim().toLowerCase();

        // Check whether email already exists
        if (userDao.getUserByEmail(email) != null) {

            response.sendRedirect(
                    request.getContextPath() + "/signup.jsp?error=exists");
            return;
        }

        // Hash password before saving
        String hashedPassword =
                PasswordUtil.hashPassword(password);

        // Create new customer
        User user = new User(
                username,
                hashedPassword,
                email,
                phone,
                address,
                "CUSTOMER"
        );

        // Save user
        userDao.addUser(user);

        if (user.getUserId() > 0) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp?registered=success");

        } else {

            response.sendRedirect(
                    request.getContextPath() + "/signup.jsp?error=failed");
        }
    }
}
