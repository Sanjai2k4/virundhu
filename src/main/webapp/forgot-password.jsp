
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String contextPath = request.getContextPath();
    String error = request.getParameter("error");
    String sent = request.getParameter("sent");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Forgot Password | Virundhu</title>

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
    background: #FFFDF9;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
}

.container {
    width: 100%;
    max-width: 430px;
    background: white;
    padding: 40px 32px;
    border-radius: 18px;
    box-shadow: 0 8px 35px rgba(0,0,0,0.08);
}

.logo {
    text-align: center;
    color: #FF6B35;
    font-size: 30px;
    font-weight: 700;
    margin-bottom: 25px;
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
    line-height: 1.7;
    margin-bottom: 28px;
}

label {
    display: block;
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 8px;
    color: #333;
}

input {
    width: 100%;
    padding: 13px;
    border: 1px solid #ddd;
    border-radius: 9px;
    outline: none;
    font-family: inherit;
    font-size: 14px;
    margin-bottom: 20px;
}

input:focus {
    border-color: #FF6B35;
    box-shadow: 0 0 0 3px rgba(255,107,53,0.12);
}

button {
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
}

button:hover {
    background: #e95625;
    transform: translateY(-2px);
}

.back-link {
    display: block;
    text-align: center;
    margin-top: 22px;
    color: #FF6B35;
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
}

.back-link:hover {
    text-decoration: underline;
}

.message {
    padding: 12px;
    border-radius: 7px;
    font-size: 12px;
    margin-bottom: 18px;
    line-height: 1.6;
}

.error {
    color: #b42318;
    background: #fff0ee;
    border: 1px solid #ffd1ca;
}

.success {
    color: #176b37;
    background: #edf9f0;
    border: 1px solid #bce7c6;
}
</style>
</head>

<body>

<div class="container">

    <div class="logo">Virundhu</div>

    <h2>Forgot Password?</h2>

    <p class="description">
        Don't worry! Enter your registered email address.
        We'll send you a verification OTP to reset your password.
    </p>

    <% if ("empty".equals(error)) { %>
        <div class="message error">
            Please enter your email address.
        </div>
    <% } else if ("service".equals(error)) { %>
        <div class="message error">
            We couldn't process your request right now.
            Please try again later.
        </div>
    <% } else if ("sent".equals(request.getParameter("status"))) { %>
        <div class="message success">
            If an account exists for that email address,
            you will receive further password-reset instructions.
        </div>
    <% } %>

    <% if ("1".equals(sent)) { %>
        <div class="message success">
            If an account exists for that email address,
            you will receive further password-reset instructions.
        </div>
    <% } %>

    <form action="<%= contextPath %>/forgot-password" method="post">

        <label for="email">Registered Email Address</label>

        <input
            type="email"
            id="email"
            name="email"
            placeholder="Enter your email address"
            maxlength="150"
            autocomplete="email"
            required>

        <button type="submit">Send OTP</button>

    </form>
    

    <a class="back-link" href="<%= contextPath %>/login.jsp">
        &larr; Back to Login
    </a>

</div>

</body>
</html>
