
package com.tap.controller;

import java.io.IOException;

import com.tap.dao.UserDao;
import com.tap.daoimpl.UserDaoImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDao userDao;

    @Override
    public void init() throws ServletException {
        userDao = new UserDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check existing login session
        if (session == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        int userId = 0;

        // First try to get user ID from session
        Object idObject = session.getAttribute("loggedInUserId");

        if (idObject != null) {
            try {
                userId = Integer.parseInt(idObject.toString());
            } catch (NumberFormatException e) {
                userId = 0;
            }
        }

        // If ID is missing, get it from loggedInUser
        if (userId <= 0) {

            User sessionUser =
                (User) session.getAttribute("loggedInUser");

            if (sessionUser != null) {
                userId = sessionUser.getUserId();

                // Restore the missing session attribute
                session.setAttribute("loggedInUserId", userId);
            }
        }

        // If no logged-in user exists, redirect to login
        if (userId <= 0) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

     // Fetch user details from database
        User user = userDao.getUser(userId);

        // DEBUGGING START
        System.out.println("========== PROFILE DEBUG ==========");

        System.out.println("Session: " + session);

        System.out.println("User ID: " + userId);

        System.out.println("User from database: " + user);

        System.out.println("===================================");
        // DEBUGGING END

        if (user == null) {
            response.sendError(
                HttpServletResponse.SC_NOT_FOUND,
                "User profile not found."
            );
            return;
        }

        // Update session
        session.setAttribute("loggedInUser", user);
        session.setAttribute("loggedInUserId", user.getUserId());

        // Forward to JSP
        request.setAttribute("user", user);

        request.getRequestDispatcher("/profile.jsp")
               .forward(request, response);
    }
}
