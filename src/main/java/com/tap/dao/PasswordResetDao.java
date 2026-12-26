
package com.tap.dao;

import java.sql.SQLException;
import java.sql.Timestamp;

import com.tap.model.PasswordReset;

public interface PasswordResetDao {

    void invalidatePreviousOtps(int userId) throws SQLException;

    void saveOtp(int userId, String otpHash,
                 Timestamp expiresAt) throws SQLException;

    PasswordReset getLatestOtp(int userId) throws SQLException;

    void incrementAttempts(int resetId) throws SQLException;

    void markOtpAsUsed(int resetId) throws SQLException;
}
