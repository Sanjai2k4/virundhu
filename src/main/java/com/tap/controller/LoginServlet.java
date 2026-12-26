package com.tap.controller;

import java.io.IOException;

import com.tap.dao.UserDao;
import com.tap.daoimpl.UserDaoImpl;
import com.tap.model.User;
import com.tap.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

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

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validate input
        if (email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp?error=empty");
            return;
        }

        email = email.trim().toLowerCase();

        // Find user using email
        User user = userDao.getUserByEmail(email);

        // Verify password
        if (user != null
                && user.getPassword() != null
                && PasswordUtil.checkPassword(
                        password, user.getPassword())) {

            // Create or reuse session
            HttpSession session = request.getSession();

            // Prevent session fixation
            request.changeSessionId();

            // Store complete User object
            session.setAttribute("loggedInUser", user);

            // Keep existing session attributes for compatibility
            session.setAttribute("loggedInUserId", user.getUserId());
            session.setAttribute("loggedInUsername", user.getUsername());
            session.setAttribute("loggedInEmail", user.getEmail());
            session.setAttribute("loggedInRole", user.getRole());

            response.sendRedirect(request.getContextPath() + "/");

        } else {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp?error=invalid");
        }
    }
}
