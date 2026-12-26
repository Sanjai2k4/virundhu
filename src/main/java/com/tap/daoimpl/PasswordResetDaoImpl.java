
package com.tap.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;

import com.tap.dao.PasswordResetDao;
import com.tap.model.PasswordReset;
import com.tap.util.DBConnection;

public class PasswordResetDaoImpl implements PasswordResetDao {

    @Override
    public void invalidatePreviousOtps(int userId) throws SQLException {

        String query = "UPDATE password_reset "
                     + "SET isUsed = TRUE "
                     + "WHERE userId = ? AND isUsed = FALSE";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query)) {

            statement.setInt(1, userId);

            statement.executeUpdate();
        }
    }

    @Override
    public void saveOtp(int userId, String otpHash,
                        Timestamp expiresAt) throws SQLException {

        String query = "INSERT INTO password_reset "
                     + "(userId, otpHash, expiresAt, attempts, isUsed) "
                     + "VALUES (?, ?, ?, 0, FALSE)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query)) {

            statement.setInt(1, userId);
            statement.setString(2, otpHash);
            statement.setTimestamp(3, expiresAt);

            statement.executeUpdate();
        }
    }

    @Override
    public PasswordReset getLatestOtp(int userId) throws SQLException {

        PasswordReset reset = null;

        String query = "SELECT * FROM password_reset "
                     + "WHERE userId = ? "
                     + "ORDER BY createdAt DESC, resetId DESC LIMIT 1";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query)) {

            statement.setInt(1, userId);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    reset = new PasswordReset();

                    reset.setResetId(resultSet.getInt("resetId"));
                    reset.setUserId(resultSet.getInt("userId"));
                    reset.setOtpHash(resultSet.getString("otpHash"));
                    reset.setExpiresAt(resultSet.getTimestamp("expiresAt"));
                    reset.setAttempts(resultSet.getInt("attempts"));
                    reset.setUsed(resultSet.getBoolean("isUsed"));
                }
            }
        }

        return reset;
    }

    @Override
    public void incrementAttempts(int resetId) throws SQLException {

        String query = "UPDATE password_reset "
                     + "SET attempts = attempts + 1 "
                     + "WHERE resetId = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query)) {

            statement.setInt(1, resetId);

            statement.executeUpdate();
        }
    }


@Override
public void markOtpAsUsed(int resetId) throws SQLException {

    String query = "UPDATE password_reset SET isUsed = TRUE "
                 + "WHERE resetId = ? AND isUsed = FALSE";

    try (Connection connection = DBConnection.getConnection();
         PreparedStatement statement = connection.prepareStatement(query)) {

        statement.setInt(1, resetId);

        int rowsUpdated = statement.executeUpdate();

        if (rowsUpdated != 1) {
            throw new SQLException("OTP could not be marked as used.");
        }
    }
}

}
