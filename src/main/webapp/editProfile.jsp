
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="com.tap.model.User" %>

<%
    User user = (User) request.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/editProfile");
        return;
    }

    String username = user.getUsername() == null ? "" : user.getUsername();
    String email = user.getEmail() == null ? "" : user.getEmail();
    String phone = user.getPhone() == null ? "" : user.getPhone();
    String address = user.getAddress() == null ? "" : user.getAddress();

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile | Virundhu</title>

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

.edit-container {
    width: 100%;
    max-width: 600px;
    background: white;
    padding: 35px;
    border-radius: 20px;
    box-shadow: 0 12px 40px rgba(0,0,0,0.12);
}

h1 {
    text-align: center;
    color: #292929;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #888;
    margin-bottom: 30px;
}

.form-group {
    margin-bottom: 20px;
}

label {
    display: block;
    margin-bottom: 8px;
    color: #444;
    font-weight: bold;
    font-size: 14px;
}

input, textarea {
    width: 100%;
    padding: 13px 14px;
    border: 1px solid #ddd;
    border-radius: 9px;
    outline: none;
    font-size: 15px;
    transition: 0.3s;
}

input:focus, textarea:focus {
    border-color: #ff7628;
    box-shadow: 0 0 0 3px rgba(255,118,40,0.12);
}

textarea {
    resize: vertical;
    min-height: 100px;
}

.error-message {
    background: #ffe6e6;
    color: #c62828;
    padding: 12px;
    border-radius: 8px;
    margin-bottom: 20px;
    font-size: 14px;
}

.button-group {
    display: flex;
    gap: 12px;
    margin-top: 25px;
}

button, .cancel-btn {
    flex: 1;
    padding: 14px;
    border: none;
    border-radius: 9px;
    text-align: center;
    text-decoration: none;
    font-size: 15px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.save-btn {
    background: #ff7628;
    color: white;
}

.cancel-btn {
    background: #eee;
    color: #333;
}

.save-btn:hover {
    background: #e85d0b;
    transform: translateY(-2px);
}

.cancel-btn:hover {
    background: #ddd;
}

@media(max-width: 500px) {
    .edit-container {
        padding: 22px;
    }

    .button-group {
        flex-direction: column;
    }
}
</style>
</head>

<body>

<div class="edit-container">

    <h1>Edit Your Profile</h1>

    <p class="subtitle">
        Update your personal information
    </p>

    <% if (error != null) { %>
        <div class="error-message">
            <%= error %>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/editProfile"
          method="post">

        <div class="form-group">
            <label for="username">Username</label>
            <input type="text"
                   id="username"
                   name="username"
                   value="<%= username %>"
                   required>
        </div>

        <div class="form-group">
            <label for="email">Email Address</label>
            <input type="email"
                   id="email"
                   name="email"
                   value="<%= email %>"
                   required>
        </div>

        <div class="form-group">
            <label for="phone">Phone Number</label>
            <input type="tel"
                   id="phone"
                   name="phone"
                   value="<%= phone %>">
        </div>

        <div class="form-group">
            <label for="address">Delivery Address</label>
            <textarea id="address"
                      name="address"><%= address %></textarea>
        </div>

        <div class="button-group">

            <a href="<%= request.getContextPath() %>/profile"
               class="cancel-btn">
                Cancel
            </a>

            <button type="submit" class="save-btn">
                Save Changes
            </button>

        </div>

    </form>

</div>

</body>
</html>
