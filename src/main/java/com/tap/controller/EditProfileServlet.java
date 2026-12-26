
package com.tap.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.tap.dao.UserDao;
import com.tap.daoimpl.UserDaoImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/editProfile")
public class EditProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDao userDao;

    @Override
    public void init() throws ServletException {
        userDao = new UserDaoImpl();
    }

    private Integer getLoggedInUserId(HttpSession session) {

        if (session == null) {
            return null;
        }

        Object id = session.getAttribute("loggedInUserId");

        if (id != null) {
            try {
                return Integer.parseInt(id.toString());
            } catch (NumberFormatException e) {
                return null;
            }
        }

        User sessionUser = (User) session.getAttribute("loggedInUser");

        if (sessionUser != null && sessionUser.getUserId() > 0) {
            return sessionUser.getUserId();
        }

        return null;
    }

    // Display edit profile form
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        Integer userId = getLoggedInUserId(session);

        if (userId == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        User user = userDao.getUser(userId);

        if (user == null) {
            response.sendError(
                HttpServletResponse.SC_NOT_FOUND,
                "User not found."
            );
            return;
        }

        request.setAttribute("user", user);

        request.getRequestDispatcher("/editProfile.jsp")
               .forward(request, response);
    }

    // Save updated profile details
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        Integer userId = getLoggedInUserId(session);

        if (userId == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        username = username == null ? "" : username.trim();
        email = email == null ? "" : email.trim();
        phone = phone == null ? "" : phone.trim();
        address = address == null ? "" : address.trim();

        if (username.isEmpty() || email.isEmpty()) {
            request.setAttribute("error",
                "Username and email are required.");

            User user = userDao.getUser(userId);
            request.setAttribute("user", user);

            request.getRequestDispatcher("/editProfile.jsp")
                   .forward(request, response);
            return;
        }

        User user = userDao.getUser(userId);

        if (user == null) {
            response.sendError(
                HttpServletResponse.SC_NOT_FOUND,
                "User not found."
            );
            return;
        }

        // Update only editable fields
        user.setUsername(username);
        user.setEmail(email);
        user.setPhone(phone);
        user.setAddress(address);

        try {
            boolean updated = userDao.updateProfile(user);

            if (updated) {
                session.setAttribute("loggedInUser", user);
                session.setAttribute("loggedInUserId", user.getUserId());
                session.setAttribute("loggedInUsername", user.getUsername());
                session.setAttribute("loggedInEmail", user.getEmail());

                response.sendRedirect(
                    request.getContextPath() + "/profile?updated=true"
                );
            } else {
                request.setAttribute("error",
                    "Profile was not updated. Please try again.");

                request.setAttribute("user", user);

                request.getRequestDispatcher("/editProfile.jsp")
                       .forward(request, response);
            }

        } catch (SQLException e) {
            throw new ServletException(
                "Unable to update profile.", e
            );
        }
    }
}
