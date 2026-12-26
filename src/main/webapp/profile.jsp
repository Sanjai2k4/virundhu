
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="com.tap.model.User" %>

<%
    User user = (User) request.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/profile");
        return;
    }

    String username = user.getUsername() != null ? user.getUsername() : "";
    String email = user.getEmail() != null ? user.getEmail() : "";
    String phone = user.getPhone() != null ? user.getPhone() : "";
    String address = user.getAddress() != null ? user.getAddress() : "";
    String role = user.getRole() != null ? user.getRole() : "";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile | Virundhu</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    min-height: 100vh;
    background: linear-gradient(135deg, #fff1e5, #ffd6b5);
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 30px 15px;
}

.profile-card {
    width: 100%;
    max-width: 600px;
    background: white;
    border-radius: 20px;
    padding: 35px;
    box-shadow: 0 12px 40px rgba(0,0,0,0.12);
}

.profile-header {
    text-align: center;
    margin-bottom: 30px;
}

.avatar {
    width: 90px;
    height: 90px;
    margin: 0 auto 15px;
    border-radius: 50%;
    background: #ff7628;
    color: white;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 36px;
    font-weight: bold;
}

.profile-header h1 {
    font-size: 28px;
    color: #292929;
    margin-bottom: 8px;
}

.profile-header p {
    color: #888;
}

.profile-info {
    margin-top: 20px;
}

.info-row {
    padding: 16px 5px;
    border-bottom: 1px solid #eee;
}

.info-row span {
    display: block;
    font-size: 13px;
    color: #888;
    margin-bottom: 7px;
}

.info-row strong {
    display: block;
    font-size: 16px;
    color: #333;
    overflow-wrap: anywhere;
}

.buttons {
    display: flex;
    justify-content: center;
    align-items: stretch;
    gap: 12px;
    margin-top: 30px;
}

.buttons .btn {
    flex: 1;
    min-width: 0;
    padding: 14px 10px;
    text-align: center;
    text-decoration: none;
    border: none;
    border-radius: 10px;
    background: #ff7628;
    color: white;
    font-size: 14px;
    font-weight: bold;
    display: flex;
    justify-content: center;
    align-items: center;
    transition: all 0.3s ease;
    cursor: pointer;
}

.buttons .btn:hover {
    background: #e85d16;
    transform: translateY(-4px);
    box-shadow: 0 7px 18px rgba(255, 118, 40, 0.3);
}

@media(max-width: 600px) {
    .buttons {
        flex-direction: column;
    }

    .buttons .btn {
        width: 100%;
    }
}
.back {
    background: #eee;
    color: #333;
}

.edit {
    background: #ff7628;
    color: white;
}

.btn:hover {
    transform: translateY(-3px);
}

@media(max-width: 500px) {
    .profile-card {
        padding: 22px;
    }

    .buttons {
        flex-direction: column;
    }
}
.change-password {
    background: #4b5563;
    color: white;
    text-decoration: none;
    padding: 12px 22px;
    border-radius: 8px;
    display: inline-block;
    transition: 0.3s;
}

.change-password:hover {
    background: #273449;
    transform: translateY(-2px);
}
</style>
</head>

<body>

<div class="profile-card">

    <div class="profile-header">

        <div class="avatar">
            <%= username.isEmpty() ? "U" :
                username.substring(0, 1).toUpperCase() %>
        </div>

        <h1>My Profile</h1>
        <p>Welcome to your Virundhu account</p>

    </div>

    <div class="profile-info">

        <div class="info-row">
            <span>User ID</span>
            <strong><%= user.getUserId() %></strong>
        </div>

        <div class="info-row">
            <span>Username</span>
            <strong><%= username %></strong>
        </div>

        <div class="info-row">
            <span>Email Address</span>
            <strong><%= email %></strong>
        </div>

        <div class="info-row">
            <span>Phone Number</span>
            <strong><%= phone %></strong>
        </div>

        <div class="info-row">
            <span>Delivery Address</span>
            <strong><%= address %></strong>
        </div>

        <div class="info-row">
            <span>Account Role</span>
            <strong><%= role %></strong>
        </div>

    </div>

    <div class="buttons">

        <a href="<%= request.getContextPath() %>/restaurants"
           class="btn back">
            Back to Home
        </a>

        <a href="<%= request.getContextPath() %>/editProfile"
           class="btn edit">
            Edit Profile
        </a>
       <a href="<%= request.getContextPath() %>/changePassword"
   class="btn change-password">
    🔐 Change Password
</a>

    </div>

</div>

</body>
</html>
