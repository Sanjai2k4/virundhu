
package com.tap.controller;

import java.io.IOException;
import java.sql.SQLException;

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

@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDao userDao;

    @Override
    public void init() throws ServletException {
        userDao = new UserDaoImpl();
    }

    // Display change password page
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUserId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        request.getRequestDispatcher("/changePassword.jsp")
               .forward(request, response);
    }

    // Process password update
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUserId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        int userId;

        try {
            userId = Integer.parseInt(
                session.getAttribute("loggedInUserId").toString()
            );
        } catch (NumberFormatException e) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        String currentPassword =
                request.getParameter("currentPassword");

        String newPassword =
                request.getParameter("newPassword");

        String confirmPassword =
                request.getParameter("confirmPassword");

        // Check empty fields
        if (currentPassword == null || currentPassword.isEmpty()
                || newPassword == null || newPassword.isEmpty()
                || confirmPassword == null || confirmPassword.isEmpty()) {

            request.setAttribute("error",
                    "Please fill in all password fields.");

            request.getRequestDispatcher("/changePassword.jsp")
                   .forward(request, response);
            return;
        }

        // Check new password length
        if (newPassword.length() < 8) {

            request.setAttribute("error",
                    "New password must contain at least 8 characters.");

            request.getRequestDispatcher("/changePassword.jsp")
                   .forward(request, response);
            return;
        }

        // Check whether passwords match
        if (!newPassword.equals(confirmPassword)) {

            request.setAttribute("error",
                    "New password and confirm password do not match.");

            request.getRequestDispatcher("/changePassword.jsp")
                   .forward(request, response);
            return;
        }

        // Get existing user
        User user = userDao.getUser(userId);

        if (user == null) {
            response.sendError(
                HttpServletResponse.SC_NOT_FOUND,
                "User not found."
            );
            return;
        }

        // Verify current password
        if (!PasswordUtil.checkPassword(
                currentPassword, user.getPassword())) {

            request.setAttribute("error",
                    "Your current password is incorrect.");

            request.getRequestDispatcher("/changePassword.jsp")
                   .forward(request, response);
            return;
        }

        // Prevent using the same password again
        if (PasswordUtil.checkPassword(
                newPassword, user.getPassword())) {

            request.setAttribute("error",
                    "New password must be different from current password.");

            request.getRequestDispatcher("/changePassword.jsp")
                   .forward(request, response);
            return;
        }

        // Hash the new password
        String hashedPassword =
                PasswordUtil.hashPassword(newPassword);

        try {

            boolean updated =
                    userDao.updatePassword(userId, hashedPassword);

            if (updated) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/changePassword?success=true"
                );

            } else {

                request.setAttribute("error",
                        "Password update failed. Please try again.");

                request.getRequestDispatcher("/changePassword.jsp")
                       .forward(request, response);
            }

        } catch (SQLException e) {

            throw new ServletException(
                    "Unable to update password.", e);
        }
    }
}
