
package com.tap.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.Timestamp;

import com.tap.dao.UserDao;
import com.tap.dao.PasswordResetDao;

import com.tap.daoimpl.UserDaoImpl;
import com.tap.daoimpl.PasswordResetDaoImpl;

import com.tap.model.PasswordReset;
import com.tap.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDao userDao;
    private PasswordResetDao passwordResetDao;

    @Override
    public void init() throws ServletException {

        userDao = new UserDaoImpl();
        passwordResetDao = new PasswordResetDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String contextPath = request.getContextPath();

        HttpSession session = request.getSession(false);

        // Check whether OTP verification was completed.
        if (session == null
                || !Boolean.TRUE.equals(
                        session.getAttribute("passwordResetVerified"))) {

            response.sendRedirect(contextPath + "/forgot-password.jsp");
            return;
        }

        Integer userId = (Integer) session.getAttribute(
                "passwordResetUserId");

        Integer resetRecordId = (Integer) session.getAttribute(
                "passwordResetRecordId");

        if (userId == null || resetRecordId == null) {

            response.sendRedirect(contextPath + "/forgot-password.jsp");
            return;
        }

        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // Validate password fields.
        if (newPassword == null || confirmPassword == null
                || newPassword.isBlank() || confirmPassword.isBlank()) {

            response.sendRedirect(
                    contextPath + "/reset-password.jsp?error=empty");
            return;
        }

        if (newPassword.length() < 8) {

            response.sendRedirect(
                    contextPath + "/reset-password.jsp?error=weak");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {

            response.sendRedirect(
                    contextPath + "/reset-password.jsp?error=mismatch");
            return;
        }

        try {

            // Retrieve the latest OTP record.
            PasswordReset reset =
                    passwordResetDao.getLatestOtp(userId);

            if (reset == null
                    || reset.getResetId() != resetRecordId
                    || reset.isUsed()
                    || reset.getAttempts() >= 5
                    || reset.getExpiresAt() == null
                    || !reset.getExpiresAt().after(
                            new Timestamp(System.currentTimeMillis()))) {

                clearResetSession(session);

                response.sendRedirect(
                        contextPath + "/forgot-password.jsp?error=expired");
                return;
            }

            // Hash the new password using BCrypt.
            String hashedPassword =
                    PasswordUtil.hashPassword(newPassword);

            // Consume the OTP before updating the password.
            passwordResetDao.markOtpAsUsed(resetRecordId);

            // Update only the password column in MySQL.
            boolean updated = userDao.updatePassword(
                    userId, hashedPassword);

            if (!updated) {

                clearResetSession(session);

                response.sendRedirect(
                        contextPath + "/forgot-password.jsp?error=service");
                return;
            }

            // Clear password reset session attributes.
            clearResetSession(session);

            // Redirect to login after successful password reset.
            response.sendRedirect(
                    contextPath + "/login.jsp?reset=success");

        } catch (SQLException e) {

            log("Database error while resetting password.", e);

            clearResetSession(session);

            response.sendRedirect(
                    contextPath + "/forgot-password.jsp?error=service");

        } catch (Exception e) {

            log("Unexpected error while resetting password.", e);

            clearResetSession(session);

            response.sendRedirect(
                    contextPath + "/forgot-password.jsp?error=service");
        }
    }

    private void clearResetSession(HttpSession session) {

        session.removeAttribute("passwordResetUserId");
        session.removeAttribute("passwordResetVerified");
        session.removeAttribute("passwordResetRecordId");
    }
}
