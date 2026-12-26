<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    Boolean verified = (Boolean) session.getAttribute("passwordResetVerified");

    if (verified == null || !verified) {
        response.sendRedirect(request.getContextPath() + "/forgot-password.jsp");
        return;
    }

    String contextPath = request.getContextPath();
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Reset Password | Virundhu</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"
    rel="stylesheet">

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Poppins', sans-serif;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: #FFFDF9;
        padding: 20px;
    }

    .reset-container {
        width: 100%;
        max-width: 430px;
        background: #ffffff;
        padding: 40px 32px;
        border-radius: 18px;
        box-shadow: 0 8px 35px rgba(0, 0, 0, 0.09);
    }

    .logo {
        text-align: center;
        color: #FF6B35;
        font-size: 30px;
        font-weight: 700;
        margin-bottom: 10px;
    }

    h2 {
        text-align: center;
        color: #242424;
        font-size: 23px;
        margin-bottom: 10px;
    }

    .description {
        text-align: center;
        color: #777;
        font-size: 13px;
        line-height: 1.6;
        margin-bottom: 25px;
    }

    .error-message {
        background: #fff0ed;
        color: #c0392b;
        border: 1px solid #ffd1c8;
        padding: 12px;
        border-radius: 8px;
        font-size: 12px;
        margin-bottom: 20px;
        text-align: center;
    }

    .form-group {
        margin-bottom: 20px;
    }

    label {
        display: block;
        font-size: 13px;
        font-weight: 600;
        color: #333;
        margin-bottom: 8px;
    }

    .password-wrapper {
        position: relative;
    }

    input {
        width: 100%;
        padding: 13px 45px 13px 14px;
        border: 1px solid #ddd;
        border-radius: 9px;
        outline: none;
        font-family: inherit;
        font-size: 13px;
    }

    input:focus {
        border-color: #FF6B35;
        box-shadow: 0 0 0 3px rgba(255, 107, 53, 0.12);
    }

    .toggle-password {
        position: absolute;
        right: 13px;
        top: 50%;
        transform: translateY(-50%);
        cursor: pointer;
        color: #777;
        font-size: 12px;
        font-weight: 600;
        user-select: none;
    }

    .reset-btn {
        width: 100%;
        padding: 14px;
        border: none;
        border-radius: 9px;
        background: #FF6B35;
        color: white;
        font-family: inherit;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s;
        margin-top: 5px;
    }

    .reset-btn:hover {
        background: #e95725;
        transform: translateY(-2px);
    }

    .back-link {
        display: block;
        text-align: center;
        margin-top: 22px;
        color: #FF6B35;
        text-decoration: none;
        font-size: 13px;
        font-weight: 500;
    }

    .back-link:hover {
        text-decoration: underline;
    }

    .password-hint {
        color: #888;
        font-size: 11px;
        margin-top: 7px;
    }

    @media (max-width: 480px) {
        .reset-container {
            padding: 32px 22px;
        }
    }
</style>
</head>

<body>

<div class="reset-container">

    <div class="logo">Virundhu</div>

    <h2>Reset Your Password</h2>

    <p class="description">
        Create a new password for your Virundhu account.
        Make sure it is strong and secure.
    </p>

    <% if ("empty".equals(error)) { %>
        <div class="error-message">
            Please enter and confirm your new password.
        </div>
    <% } else if ("weak".equals(error)) { %>
        <div class="error-message">
            Password must contain at least 8 characters.
        </div>
    <% } else if ("mismatch".equals(error)) { %>
        <div class="error-message">
            Passwords do not match. Please try again.
        </div>
    <% } %>

    <form action="<%= contextPath %>/reset-password" method="post">

        <div class="form-group">

            <label for="newPassword">New Password</label>

            <div class="password-wrapper">

                <input type="password"
                    id="newPassword"
                    name="newPassword"
                    placeholder="Enter your new password"
                    minlength="8"
                    autocomplete="new-password"
                    required>

                <span class="toggle-password"
                    onclick="togglePassword('newPassword', this)">
                    Show
                </span>

            </div>

            <p class="password-hint">
                Password must contain at least 8 characters.
            </p>

        </div>

        <div class="form-group">

            <label for="confirmPassword">Confirm Password</label>

            <div class="password-wrapper">

                <input type="password"
                    id="confirmPassword"
                    name="confirmPassword"
                    placeholder="Confirm your new password"
                    minlength="8"
                    autocomplete="new-password"
                    required>

                <span class="toggle-password"
                    onclick="togglePassword('confirmPassword', this)">
                    Show
                </span>

            </div>

        </div>

        <button type="submit" class="reset-btn">
            Reset Password
        </button>

    </form>

    <a href="<%= contextPath %>/login.jsp" class="back-link">
        Back to Login
    </a>

</div>

<script>
    function togglePassword(inputId, element) {

        const passwordInput = document.getElementById(inputId);

        if (passwordInput.type === "password") {
            passwordInput.type = "text";
            element.textContent = "Hide";
        } else {
            passwordInput.type = "password";
            element.textContent = "Show";
        }
    }
</script>

</body>
</html>