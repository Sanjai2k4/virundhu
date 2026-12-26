
package com.tap.controller;

import java.io.IOException;
import java.security.SecureRandom;
import java.sql.SQLException;
import java.sql.Timestamp;

import com.tap.dao.UserDao;
import com.tap.dao.PasswordResetDao;
import com.tap.daoimpl.UserDaoImpl;
import com.tap.daoimpl.PasswordResetDaoImpl;
import com.tap.model.User;
import com.tap.util.PasswordUtil;
import com.tap.util.EmailUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDao userDao;
    private PasswordResetDao passwordResetDao;

    private static final SecureRandom RANDOM = new SecureRandom();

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

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");

        HttpSession session = request.getSession();

        // Validate email
        if (email == null || email.trim().isEmpty()) {
            response.sendRedirect(
                contextPath + "/forgot-password.jsp?error=empty"
            );
            return;
        }

        email = email.trim().toLowerCase();

        try {

            // Find registered user
            User user = userDao.getUserByEmail(email);

            // Do not reveal whether the email is registered
            if (user == null) {

                clearResetSession(session);

                response.sendRedirect(
                    contextPath + "/forgot-password.jsp?sent=1"
                );

                return;
            }

            // Generate six-digit OTP
            int otpNumber = RANDOM.nextInt(1000000);

            String otp = String.format("%06d", otpNumber);

            // Hash OTP using BCrypt
            String otpHash = PasswordUtil.hashPassword(otp);

            // OTP expires after five minutes
            Timestamp expiryTime = new Timestamp(
                System.currentTimeMillis() + (5 * 60 * 1000)
            );

            // Invalidate previous OTPs
            passwordResetDao.invalidatePreviousOtps(
                user.getUserId()
            );

            // Save new OTP hash
            passwordResetDao.saveOtp(
                user.getUserId(),
                otpHash,
                expiryTime
            );

            // Prepare email
            String subject = "Virundhu - Password Reset OTP";

            String message =
                "Hello " + user.getUsername() + ",\n\n"
                + "We received a request to reset your Virundhu password.\n\n"
                + "Your verification OTP is: " + otp + "\n\n"
                + "This OTP expires in 5 minutes.\n"
                + "Please do not share this OTP with anyone.\n\n"
                + "If you did not request this password reset, "
                + "please ignore this email.\n\n"
                + "Regards,\n"
                + "Virundhu Team";

            // Send OTP through Gmail
            EmailUtil.sendEmail(email, subject, message);

            // Store session information only after email succeeds
            session.setAttribute(
                "passwordResetUserId",
                user.getUserId()
            );

            session.removeAttribute("passwordResetVerified");
            session.removeAttribute("passwordResetRecordId");

            // Redirect to OTP verification page
            response.sendRedirect(
                contextPath + "/verify-otp.jsp?sent=1"
            );

        } catch (SQLException e) {

            log("Database error during password reset request.", e);

            clearResetSession(session);

            response.sendRedirect(
                contextPath + "/forgot-password.jsp?error=service"
            );

        } catch (Exception e) {

            log("Unable to send password reset OTP.", e);

            clearResetSession(session);

            response.sendRedirect(
                contextPath + "/forgot-password.jsp?error=service"
            );
        }
    }

    private void clearResetSession(HttpSession session) {

        session.removeAttribute("passwordResetUserId");
        session.removeAttribute("passwordResetVerified");
        session.removeAttribute("passwordResetRecordId");
    }
}
