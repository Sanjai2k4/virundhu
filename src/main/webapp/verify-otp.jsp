
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("passwordResetUserId") == null) {
        response.sendRedirect(request.getContextPath() + "/forgot-password.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Verify OTP | Virundhu</title>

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

.container {
    width: 100%;
    max-width: 430px;
    background: #fff;
    padding: 42px 38px;
    border-radius: 22px;
    box-shadow: 0 12px 45px rgba(80, 48, 20, 0.10);
}

.logo {
    text-align: center;
    color: #ff6b35;
    font-size: 34px;
    font-weight: 800;
    margin-bottom: 28px;
}

.logo span {
    color: #292522;
}

.heading {
    text-align: center;
    margin-bottom: 28px;
}

.heading h1 {
    font-size: 26px;
    margin-bottom: 10px;
}

.heading p {
    color: #888;
    font-size: 14px;
    line-height: 1.6;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 10px;
}

.form-group input {
    width: 100%;
    padding: 15px;
    border: 1px solid #e8e1da;
    border-radius: 10px;
    outline: none;
    font-size: 20px;
    letter-spacing: 8px;
    text-align: center;
}

.form-group input:focus {
    border-color: #ff6b35;
    box-shadow: 0 0 0 3px rgba(255, 107, 53, 0.10);
}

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
    transition: 0.25s;
}

.submit-btn:hover {
    background: #e95825;
    transform: translateY(-2px);
    box-shadow: 0 7px 18px rgba(255, 107, 53, 0.25);
}

.message {
    padding: 12px;
    border-radius: 8px;
    font-size: 13px;
    text-align: center;
    margin-bottom: 20px;
}

.success-message {
    background: #edf9ef;
    color: #247a37;
}

.error-message {
    background: #fff0ed;
    color: #c0392b;
}

.back-link {
    display: block;
    text-align: center;
    margin-top: 23px;
    color: #ff6b35;
    font-size: 13px;
    font-weight: 600;
    text-decoration: none;
}

.back-link:hover {
    text-decoration: underline;
}

</style>
</head>

<body>

<div class="container">

    <div class="logo">Virundhu<span>.</span></div>

    <div class="heading">

        <h1>Verify Your OTP</h1>

        <p>
            We've sent a six-digit verification code
            to your registered email address.
            Please enter it below.
        </p>

    </div>

    <% if ("1".equals(request.getParameter("sent"))) { %>

        <div class="message success-message">
            If the email is registered, a verification code
            has been sent. Please check your inbox.
        </div>

    <% } %>

    <% if ("invalid".equals(request.getParameter("error"))) { %>

        <div class="message error-message">
            Invalid OTP. Please try again.
        </div>

    <% } else if ("expired".equals(request.getParameter("error"))) { %>

        <div class="message error-message">
            Your OTP has expired. Please request a new one.
        </div>

    <% } else if ("attempts".equals(request.getParameter("error"))) { %>

        <div class="message error-message">
            Maximum verification attempts reached.
            Please request a new OTP.
        </div>

    <% } %>

    <form action="<%= request.getContextPath() %>/verify-otp"
          method="post">

        <div class="form-group">

            <label for="otp">Enter 6-Digit OTP</label>

            <input
                type="text"
                id="otp"
                name="otp"
                placeholder="000000"
                inputmode="numeric"
                pattern="[0-9]{6}"
                maxlength="6"
                autocomplete="one-time-code"
                required>

        </div>

        <button type="submit" class="submit-btn">
            Verify OTP
        </button>

    </form>

    <a href="<%= request.getContextPath() %>/forgot-password.jsp"
       class="back-link">

        Request a New OTP

    </a>

</div>

</body>
</html>
