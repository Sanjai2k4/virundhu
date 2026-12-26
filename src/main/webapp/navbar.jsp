
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="com.tap.model.User" %>
<%@ page import="com.tap.model.Cart" %>

<!-- GOOGLE FONTS -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Pacifico&family=Poppins:wght@400;500;600;700&display=swap"
      rel="stylesheet">

<!-- COMMON CSS -->
<link rel="stylesheet"
      href="<%= request.getContextPath() %>/css/virundhu-common.css">

<%
    String currentPage = request.getRequestURI();

    boolean isMenuPage =
            currentPage != null &&
            currentPage.endsWith("menu.jsp");

    // CART COUNT
    Cart navbarCart =
            (Cart) session.getAttribute("cart");

    int navbarCartCount = 0;

    if (navbarCart != null) {
        navbarCartCount = navbarCart.getTotalQuantity();
    }

    // LOGIN SESSION
    User loggedInUser =
            (User) session.getAttribute("loggedInUser");

    boolean isLoggedIn = loggedInUser != null;

    String loggedInUsername = "";

    if (isLoggedIn && loggedInUser.getUsername() != null) {
        loggedInUsername = loggedInUser.getUsername();
    }
%>

<!-- VIRUNDHU NAVBAR -->
<nav class="virundhu-navbar">

    <div class="virundhu-nav-container">

        <!-- LOGO -->
        <a href="<%= request.getContextPath() %>/restaurants"
           class="virundhu-brand">
            Virundhu
        </a>

        <!-- MOBILE MENU BUTTON -->
        <button type="button"
                class="virundhu-menu-toggle"
                id="virundhu-menu-toggle"
                aria-label="Open navigation menu"
                aria-expanded="false">
            ☰
        </button>

        <!-- NAVIGATION LINKS -->
        <div class="virundhu-nav-links"
             id="virundhu-nav-links">

            <% if (isLoggedIn) { %>

                <!-- GREETING -->
                <span class="virundhu-greeting">
                    Hello, <%= loggedInUsername %>!
                </span>

            <% } %>

            <!-- HOME -->
            <a href="<%= request.getContextPath() %>/restaurants"
               class="virundhu-nav-link">
                Home
            </a>

            <% if (isLoggedIn) { %>

                <!-- PROFILE DROPDOWN -->
                <div class="virundhu-profile-dropdown"
                     id="virundhu-profile-dropdown">

                    <button type="button"
                            class="virundhu-profile-trigger"
                            id="virundhu-profile-trigger"
                            aria-expanded="false">

                        <!-- ANIMATED PERSON ICON -->
                        <svg class="virundhu-person-icon"
                             viewBox="0 0 24 24"
                             fill="none"
                             xmlns="http://www.w3.org/2000/svg">

                            <circle cx="12" cy="8"
                                    r="4"
                                    stroke="currentColor"
                                    stroke-width="2"/>

                            <path d="M4 21C4 16.58 7.58 13 12 13C16.42 13 20 16.58 20 21"
                                  stroke="currentColor"
                                  stroke-width="2"
                                  stroke-linecap="round"/>
                        </svg>

                        <span>Profile</span>

                        <span class="virundhu-profile-arrow">⌄</span>

                    </button>

                    <!-- DROPDOWN ITEMS -->
                    <div class="virundhu-profile-menu"
                         id="virundhu-profile-menu">

                        <a href="<%= request.getContextPath() %>/myOrders">
                            <span>📦</span> My Orders
                        </a>

                        <a href="<%= request.getContextPath() %>/profile">
                            <span>👤</span> My Profile
                        </a>

                        <div class="virundhu-dropdown-divider"></div>

                        <a href="<%= request.getContextPath() %>/logout"
                           class="virundhu-logout-item">
                            <span>↪</span> Logout
                        </a>

                    </div>

                </div>

            <% } else { %>

                <!-- GUEST AUTHENTICATION -->
                <a href="<%= request.getContextPath() %>/login.jsp"
                   class="virundhu-login-btn">
                    Login
                </a>

                <a href="<%= request.getContextPath() %>/signup.jsp"
                   class="virundhu-login-btn">
                    Sign Up
                </a>

            <% } %>

            <!-- CART -->
            <% if (isMenuPage) { %>

                <a href="<%= request.getContextPath() %>/cart"
                   class="virundhu-cart-link">

                    🛒 Cart

                    <span id="cart-count">
                        <%= navbarCartCount %>
                    </span>

                </a>

            <% } %>

        </div>

    </div>

</nav>

<!-- NAVBAR JAVASCRIPT -->
<script>

document.addEventListener("DOMContentLoaded", function () {

    // MOBILE MENU
    const menuToggle =
        document.getElementById("virundhu-menu-toggle");

    const navLinks =
        document.getElementById("virundhu-nav-links");

    if (menuToggle && navLinks) {

        menuToggle.addEventListener("click", function () {

            navLinks.classList.toggle("active");

            const isOpen =
                navLinks.classList.contains("active");

            menuToggle.setAttribute(
                "aria-expanded",
                isOpen
            );

        });

    }

    // PROFILE DROPDOWN
    const profileDropdown =
        document.getElementById("virundhu-profile-dropdown");

    const profileTrigger =
        document.getElementById("virundhu-profile-trigger");

    if (profileDropdown && profileTrigger) {

        profileTrigger.addEventListener("click", function (event) {

            event.stopPropagation();

            profileDropdown.classList.toggle("open");

            const isOpen =
                profileDropdown.classList.contains("open");

            profileTrigger.setAttribute(
                "aria-expanded",
                isOpen
            );

        });

        // CLOSE WHEN CLICKING OUTSIDE
        document.addEventListener("click", function (event) {

            if (!profileDropdown.contains(event.target)) {

                profileDropdown.classList.remove("open");

                profileTrigger.setAttribute(
                    "aria-expanded",
                    "false"
                );

            }

        });

        // CLOSE WITH ESCAPE KEY
        document.addEventListener("keydown", function (event) {

            if (event.key === "Escape") {

                profileDropdown.classList.remove("open");

                profileTrigger.setAttribute(
                    "aria-expanded",
                    "false"
                );

            }

        });

    }

});

</script>
