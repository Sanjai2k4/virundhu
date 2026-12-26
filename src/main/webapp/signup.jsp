<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    if (session.getAttribute("loggedInUser") != null) {
        response.sendRedirect(request.getContextPath() + "/");
        return;
    }

    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Create Account | Virundhu</title>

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
            padding: 35px 15px;
            color: #292522;
        }

        .signup-container {
            width: 100%;
            max-width: 470px;
            background: #ffffff;
            padding: 38px;
            border-radius: 22px;
            box-shadow: 0 12px 45px rgba(80, 48, 20, 0.10);
        }

        .logo {
            text-align: center;
            color: #ff6b35;
            font-size: 32px;
            font-weight: 800;
            letter-spacing: -1px;
            margin-bottom: 25px;
        }

        .logo span {
            color: #292522;
        }

        .heading {
            text-align: center;
            margin-bottom: 27px;
        }

        .heading h1 {
            font-size: 27px;
            margin-bottom: 8px;
        }

        .heading p {
            color: #888;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 17px;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .form-group input {
            width: 100%;
            padding: 13px 14px;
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

        .login-link {
            text-align: center;
            margin-top: 23px;
            font-size: 14px;
            color: #777;
        }

        .login-link a {
            color: #ff6b35;
            text-decoration: none;
            font-weight: 700;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        .error-message {
            background: #fff0ed;
            color: #c0392b;
            padding: 11px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 18px;
            text-align: center;
        }

        @media(max-width: 480px) {
            .signup-container {
                padding: 27px 20px;
            }

            .heading h1 {
                font-size: 23px;
            }
        }
    </style>

</head>

<body>

    <div class="signup-container">

        <div class="logo">
            Virundhu<span>.</span>
        </div>

        <div class="heading">
            <h1>Create Your Account</h1>
            <p>Join Virundhu and enjoy delicious food.</p>
        </div>

        <!-- REGISTRATION ERROR MESSAGES -->

        <% if ("google_account_not_found".equals(error)) { %>

            <div class="error-message">
                Your Google account is not registered with Virundhu.
                Please create an account first.
            </div>

        <% } else if ("exists".equals(error)) { %>

            <div class="error-message">
                This email is already registered.
            </div>

        <% } else if ("empty".equals(error)) { %>

            <div class="error-message">
                Please fill in all required fields.
            </div>

        <% } else if ("failed".equals(error)) { %>

            <div class="error-message">
                Registration failed. Please try again.
            </div>

        <% } %>

        <!-- SIGNUP FORM -->

        <form action="<%= request.getContextPath() %>/register"
              method="post">

            <div class="form-group">

                <label>Full Name *</label>

                <input type="text"
                       name="username"
                       placeholder="Enter your full name"
                       maxlength="100"
                       autocomplete="name"
                       required>

            </div>

            <div class="form-group">

                <label>Email Address *</label>

                <input type="email"
                       name="email"
                       placeholder="Enter your email"
                       maxlength="150"
                       autocomplete="email"
                       required>

            </div>

            <div class="form-group">

                <label>Phone Number</label>

                <input type="tel"
                       name="phone"
                       placeholder="Enter your phone number"
                       maxlength="20"
                       autocomplete="tel">

            </div>

            <div class="form-group">

                <label>Delivery Address</label>

                <input type="text"
                       name="address"
                       placeholder="Enter your address"
                       maxlength="255"
                       autocomplete="street-address">

            </div>

            <div class="form-group">

                <label>Password *</label>

                <div class="password-wrapper">

                    <input type="password"
                           id="password"
                           name="password"
                           placeholder="Create a password"
                           minlength="8"
                           required
                           autocomplete="new-password">

                    <button type="button"
                            class="toggle-password"
                            onclick="togglePassword()">
                        Show
                    </button>

                </div>

            </div>

            <button type="submit" class="submit-btn">
                Create Account
            </button>

        </form>

        <div class="login-link">

            Already have an account?

            <a href="<%= request.getContextPath() %>/login.jsp">
                Login
            </a>

        </div>

    </div>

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