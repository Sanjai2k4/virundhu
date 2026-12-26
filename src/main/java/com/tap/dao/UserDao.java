
package com.tap.dao;

import java.sql.SQLException;
import java.util.List;

import com.tap.model.User;

public interface UserDao {

    // Add new user
    void addUser(User user);

    // Safe user registration
    boolean addUserSafely(User user) throws SQLException;

    // Get user by ID
    User getUser(int userId);

    // Get user by email
    User getUserByEmail(String email);

    // Get all users
    List<User> getAllUsers();

    // Update complete user details
    void updateUser(User user);

    // Update only profile details
    boolean updateProfile(User user) throws SQLException;

    // Update password
    boolean updatePassword(int userId, String newPassword)
            throws SQLException;

    // Delete user
    void deleteUser(int userId);
}
