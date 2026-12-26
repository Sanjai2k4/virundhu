
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("loggedInUser") != null) {
        response.sendRedirect(request.getContextPath() + "/");
        return;
    }

    String contextPath = request.getContextPath();
    String error = request.getParameter("error");
    String registered = request.getParameter("registered");
    String reset = request.getParameter("reset");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login | Virundhu</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    min-height: 100vh;
    background: #fffaf5;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
    color: #292522;
}

.login-container {
    width: 100%;
    max-width: 430px;
    background: #ffffff;
    padding: 42px 38px;
    border-radius: 22px;
    box-shadow: 0 12px 45px rgba(80, 48, 20, 0.10);
}

.logo {
    text-align: center;
    color: #ff6b35;
    font-size: 34px;
    font-weight: 800;
    letter-spacing: -1px;
    margin-bottom: 28px;
}

.logo span {
    color: #292522;
}

.heading {
    text-align: center;
    margin-bottom: 30px;
}

.heading h1 {
    font-size: 27px;
    margin-bottom: 9px;
}

.heading p {
    color: #888;
    font-size: 14px;
}

.form-group {
    margin-bottom: 21px;
}

.form-group label {
    display: block;
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 9px;
}

.form-group input {
    width: 100%;
    padding: 14px;
    border: 1px solid #e8e1da;
    border-radius: 10px;
    outline: none;
    font-size: 14px;
    background: #fffdfb;
    transition: 0.25s;
}

.form-group input:focus {
    border-color: #ff6b35;
    box-shadow: 0 0 0 3px rgba(255, 107, 53, 0.10);
}

.password-wrapper {
    position: relative;
}

.password-wrapper input {
    padding-right: 75px;
}

.toggle-password {
    position: absolute;
    right: 13px;
    top: 50%;
    transform: translateY(-50%);
    border: none;
    background: none;
    color: #ff6b35;
    cursor: pointer;
    font-weight: 600;
}

/* Forgot Password */
.forgot-password {
    display: block;
    text-align: right;
    color: #ff6b35;
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
    margin-top: -10px;
    margin-bottom: 20px;
    transition: 0.25s;
}

.forgot-password:hover {
    color: #e95825;
    text-decoration: underline;
}

/* Login Button */
.submit-btn {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 11px;
    background: #ff6b35;
    color: white;
    font-size: 15px;
    font-weight: 700;
    cursor: pointer;
    margin-top: 8px;
    transition: 0.25s;
}

.submit-btn:hover {
    background: #e95825;
    transform: translateY(-2px);
    box-shadow: 0 7px 18px rgba(255, 107, 53, 0.25);
}

/* OR Divider */
.divider {
    display: flex;
    align-items: center;
    gap: 14px;
    margin: 22px 0;
    color: #999;
    font-size: 13px;
}

.divider::before,
.divider::after {
    content: "";
    flex: 1;
    height: 1px;
    background: #e8e1da;
}

/* Google Sign-In Button */
.google-btn {
    width: 100%;
    min-height: 48px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 12px;
    padding: 12px;
    border: 1px solid #e3e3e3;
    border-radius: 11px;
    background: #ffffff;
    color: #333333;
    text-decoration: none;
    font-size: 14px;
    font-weight: 600;
    transition: 0.25s;
}

.google-btn:hover {
    background: #fffaf5;
    border-color: #ff6b35;
    box-shadow: 0 5px 15px rgba(80, 48, 20, 0.08);
    transform: translateY(-2px);
}

.google-btn svg {
    width: 19px;
    height: 19px;
    flex-shrink: 0;
}

/* Error Message */
.error-message {
    background: #fff0ed;
    color: #c0392b;
    border: 1px solid #f5c6cb;
    padding: 12px;
    border-radius: 8px;
    font-size: 13px;
    margin-bottom: 20px;
    text-align: center;
}

/* Success Message */
.success-message {
    background: #edf9ef;
    color: #247a37;
    border: 1px solid #b7e4c7;
    padding: 12px;
    border-radius: 8px;
    font-size: 13px;
    margin-bottom: 20px;
    text-align: center;
}

/* Signup Link */
.signup-link {
    text-align: center;
    margin-top: 25px;
    font-size: 14px;
    color: #777;
}

.signup-link a {
    color: #ff6b35;
    text-decoration: none;
    font-weight: 700;
}

.signup-link a:hover {
    text-decoration: underline;
}

/* Responsive Design */
@media(max-width: 480px) {
    .login-container {
        padding: 30px 22px;
    }

    .heading h1 {
        font-size: 24px;
    }
}
</style>
</head>

<body>

<div class="login-container">

    <!-- Virundhu Logo -->
    <div class="logo">
        Virundhu<span>.</span>
    </div>

    <!-- Heading -->
    <div class="heading">
        <h1>Welcome Back!</h1>
        <p>Login to continue your delicious journey.</p>
    </div>

    <!-- Login Error Messages -->
    <% if ("invalid".equals(error)) { %>
        <div class="error-message">
            Invalid email or password. Please try again.
        </div>
    <% } else if ("empty".equals(error)) { %>
        <div class="error-message">
            Please enter your email and password.
        </div>
    <% } else if ("google".equals(error)) { %>
        <div class="error-message">
            Google Sign-In failed. Please try again.
        </div>
    <% } %>

    <!-- Registration Success -->
    <% if ("success".equals(registered)) { %>
        <div class="success-message">
            Account created successfully! Please login.
        </div>
    <% } %>

    <!-- Password Reset Success -->
    <% if ("success".equals(reset)) { %>
        <div class="success-message">
            Password reset successfully!
            Please login using your new password.
        </div>
    <% } %>

    <!-- Normal Login Form -->
    <form action="<%= contextPath %>/login"
          method="post"
          autocomplete="off"
          id="loginForm">

        <!-- Email -->
        <div class="form-group">
            <label for="email">Email Address</label>

            <input
                type="email"
                id="email"
                name="email"
                placeholder="Enter your email"
                autocomplete="email"
                autocapitalize="none"
                spellcheck="false"
                maxlength="150"
                required>
        </div>

        <!-- Password -->
        <div class="form-group">
            <label for="password">Password</label>

            <div class="password-wrapper">
                <input
                    type="password"
                    id="password"
                    name="password"
                    placeholder="Enter your password"
                    autocomplete="new-password"
                    required>

                <button
                    type="button"
                    class="toggle-password"
                    onclick="togglePassword()">
                    Show
                </button>
            </div>
        </div>

        <!-- Forgot Password -->
        <a href="<%= contextPath %>/forgot-password.jsp"
           class="forgot-password">
            Forgot Password?
        </a>

        <!-- Login Button -->
        <button type="submit" class="submit-btn">
            Login
        </button>

    </form>

    <!-- OR Divider -->
    <div class="divider">OR</div>

    <!-- Google Sign-In -->
    <a href="<%= contextPath %>/google-login"
       class="google-btn">

        <svg viewBox="0 0 48 48" aria-hidden="true">
            <path fill="#EA4335"
                d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z"/>
            <path fill="#4285F4"
                d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.73 7.18l7.62 5.91c4.45-4.11 7.15-10.16 7.15-17.56z"/>
            <path fill="#FBBC05"
                d="M10.53 28.59A14.4 14.4 0 0 1 9.75 24c0-1.59.27-3.13.76-4.59l-7.98-6.19A23.9 23.9 0 0 0 0 24c0 3.87.93 7.52 2.56 10.78l7.97-6.19z"/>
            <path fill="#34A853"
                d="M24 48c6.48 0 11.93-2.13 15.91-5.89l-7.62-5.91c-2.11 1.43-4.81 2.28-8.29 2.28-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 43.62 14.62 48 24 48z"/>
        </svg>

        Continue with Google
    </a>

    <!-- Signup Link -->
    <div class="signup-link">
        Don't have an account?
        <a href="<%= contextPath %>/signup.jsp">
            Create Account
        </a>
    </div>

</div>

<!-- Show / Hide Password -->
<script>
function togglePassword() {
    const password = document.getElementById("password");
    const button = document.querySelector(".toggle-password");

    if (password.type === "password") {
        password.type = "text";
        button.textContent = "Hide";
    } else {
        password.type = "password";
        button.textContent = "Show";
    }
}
</script>

</body>
</html>
