
package com.tap.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.Timestamp;

import com.tap.dao.PasswordResetDao;
import com.tap.daoimpl.PasswordResetDaoImpl;
import com.tap.model.PasswordReset;
import com.tap.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/verify-otp")
public class VerifyOtpServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private PasswordResetDao passwordResetDao;

    @Override
    public void init() throws ServletException {
        passwordResetDao = new PasswordResetDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String contextPath = request.getContextPath();

        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("passwordResetUserId") == null) {

            response.sendRedirect(contextPath + "/forgot-password.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("passwordResetUserId");

        String otp = request.getParameter("otp");

        if (otp == null || !otp.matches("\\d{6}")) {
            response.sendRedirect(contextPath
                    + "/verify-otp.jsp?error=invalid");
            return;
        }

        try {

            PasswordReset reset = passwordResetDao.getLatestOtp(userId);

            if (reset == null || reset.isUsed()) {
                response.sendRedirect(contextPath
                        + "/verify-otp.jsp?error=invalid");
                return;
            }

            if (reset.getExpiresAt() == null
                    || !reset.getExpiresAt().after(
                            new Timestamp(System.currentTimeMillis()))) {

                response.sendRedirect(contextPath
                        + "/verify-otp.jsp?error=expired");
                return;
            }

            if (reset.getAttempts() >= 5) {
                response.sendRedirect(contextPath
                        + "/verify-otp.jsp?error=attempts");
                return;
            }

            boolean isValidOtp = PasswordUtil.checkPassword(
                    otp, reset.getOtpHash());

            if (!isValidOtp) {

                passwordResetDao.incrementAttempts(reset.getResetId());

                if (reset.getAttempts() + 1 >= 5) {
                    response.sendRedirect(contextPath
                            + "/verify-otp.jsp?error=attempts");
                } else {
                    response.sendRedirect(contextPath
                            + "/verify-otp.jsp?error=invalid");
                }

                return;
            }

            // OTP verified successfully.
            session.setAttribute("passwordResetVerified", true);
            session.setAttribute("passwordResetRecordId",
                    reset.getResetId());

            response.sendRedirect(contextPath + "/reset-password.jsp");

        } catch (SQLException e) {

            log("Database error while verifying password reset OTP.", e);

            response.sendRedirect(contextPath
                    + "/verify-otp.jsp?error=service");

        } catch (Exception e) {

            log("Unexpected error while verifying password reset OTP.", e);

            response.sendRedirect(contextPath
                    + "/verify-otp.jsp?error=service");
        }
    }
}
