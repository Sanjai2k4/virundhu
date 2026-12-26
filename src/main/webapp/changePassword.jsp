
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    String error = (String) request.getAttribute("error");
    boolean success = "true".equals(request.getParameter("success"));
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Change Password | Virundhu</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 25px;
    background: linear-gradient(135deg, #fff3e8, #ffe0c2, #fff7ef);
}

.password-container {
    width: 100%;
    max-width: 460px;
    padding: 38px;
    background: rgba(255, 255, 255, 0.94);
    border-radius: 22px;
    box-shadow: 0 15px 45px rgba(100, 55, 20, 0.14);
}

.icon {
    width: 65px;
    height: 65px;
    margin: 0 auto 18px;
    display: flex;
    justify-content: center;
    align-items: center;
    border-radius: 50%;
    background: #fff0df;
    font-size: 30px;
}

h2 {
    text-align: center;
    color: #382316;
    margin-bottom: 8px;
    font-size: 27px;
}

.subtitle {
    text-align: center;
    color: #88796e;
    font-size: 14px;
    margin-bottom: 28px;
}

.form-group {
    margin-bottom: 19px;
}

label {
    display: block;
    margin-bottom: 8px;
    color: #49382d;
    font-size: 14px;
    font-weight: 600;
}

.password-field {
    position: relative;
}

input {
    width: 100%;
    padding: 13px 48px 13px 14px;
    border: 1px solid #e4d7cd;
    border-radius: 10px;
    outline: none;
    font-size: 14px;
    background: #fffdfb;
    transition: 0.3s;
}

input:focus {
    border-color: #e87924;
    box-shadow: 0 0 0 3px rgba(232, 121, 36, 0.12);
}

.toggle-password {
    position: absolute;
    right: 13px;
    top: 50%;
    transform: translateY(-50%);
    border: none;
    background: transparent;
    cursor: pointer;
    color: #a36b43;
    font-size: 12px;
    font-weight: 600;
}

.message {
    padding: 12px;
    border-radius: 9px;
    font-size: 13px;
    margin-bottom: 18px;
    text-align: center;
}

.error {
    background: #ffe8e8;
    color: #c62828;
}

.success {
    background: #e7f8eb;
    color: #218838;
}

.submit-btn {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 10px;
    background: linear-gradient(135deg, #f58a35, #e45d17);
    color: white;
    font-size: 15px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
}

.submit-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 7px 18px rgba(228, 93, 23, 0.25);
}

.back-link {
    display: block;
    margin-top: 20px;
    text-align: center;
    text-decoration: none;
    color: #a65c2c;
    font-size: 14px;
    font-weight: 600;
}

.back-link:hover {
    color: #e45d17;
}

.password-hint {
    margin-top: 7px;
    color: #99877a;
    font-size: 11px;
}

@media (max-width: 480px) {
    .password-container {
        padding: 27px 21px;
    }
}
</style>
</head>

<body>

<div class="password-container">

    <div class="icon">🔐</div>

    <h2>Change Password</h2>

    <p class="subtitle">
        Keep your Virundhu account secure with a new password.
    </p>

    <% if (error != null) { %>
        <div class="message error">
            <%= error %>
        </div>
    <% } %>

    <% if (success) { %>
        <div class="message success">
            Your password has been changed successfully!
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/changePassword"
          method="post">

        <div class="form-group">
            <label for="currentPassword">Current Password</label>

            <div class="password-field">
                <input type="password"
                       id="currentPassword"
                       name="currentPassword"
                       placeholder="Enter current password"
                       autocomplete="current-password"
                       required>

                <button type="button"
                        class="toggle-password"
                        onclick="togglePassword('currentPassword', this)">
                    Show
                </button>
            </div>
        </div>

        <div class="form-group">
            <label for="newPassword">New Password</label>

            <div class="password-field">
                <input type="password"
                       id="newPassword"
                       name="newPassword"
                       placeholder="Enter new password"
                       minlength="8"
                       autocomplete="new-password"
                       required>

                <button type="button"
                        class="toggle-password"
                        onclick="togglePassword('newPassword', this)">
                    Show
                </button>
            </div>

            <p class="password-hint">
                Password must contain at least 8 characters.
            </p>
        </div>

        <div class="form-group">
            <label for="confirmPassword">Confirm New Password</label>

            <div class="password-field">
                <input type="password"
                       id="confirmPassword"
                       name="confirmPassword"
                       placeholder="Confirm new password"
                       minlength="8"
                       autocomplete="new-password"
                       required>

                <button type="button"
                        class="toggle-password"
                        onclick="togglePassword('confirmPassword', this)">
                    Show
                </button>
            </div>
        </div>

        <button type="submit" class="submit-btn">
            Update Password
        </button>

    </form>

    <a href="<%= request.getContextPath() %>/profile"
       class="back-link">
        ← Back to My Profile
    </a>

</div>

<script>
function togglePassword(fieldId, button) {
    const field = document.getElementById(fieldId);

    if (field.type === "password") {
        field.type = "text";
        button.textContent = "Hide";
    } else {
        field.type = "password";
        button.textContent = "Show";
    }
}
</script>

</body>
</html>
