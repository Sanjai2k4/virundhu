<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!-- =====================================================
     VIRUNDHU NAVBAR
     ===================================================== -->

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect"
      href="https://fonts.gstatic.com"
      crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Pacifico&family=Poppins:wght@400;500;600;700&display=swap"
      rel="stylesheet">

<link rel="stylesheet"
      href="<%= request.getContextPath() %>/css/virundhu-common.css">


<%
    String currentPage = request.getRequestURI();

    boolean isMenuPage =
            currentPage != null &&
            currentPage.endsWith("menu.jsp");

    com.tap.model.Cart navbarCart =
            (com.tap.model.Cart) session.getAttribute("cart");

    int navbarCartCount = 0;

    if (navbarCart != null) {
        navbarCartCount =
                navbarCart.getTotalQuantity();
    }
%>


<nav class="virundhu-navbar">

    <div class="virundhu-nav-container">

        <!-- =================================================
             VIRUNDHU LOGO
             ================================================= -->

        <a href="<%= request.getContextPath() %>/restaurants"
           class="virundhu-brand">

            Virundhu

        </a>


        <!-- =================================================
             MOBILE MENU BUTTON
             ================================================= -->

        <button
            type="button"
            class="virundhu-menu-toggle"
            id="virundhu-menu-toggle"
            aria-label="Open navigation menu">

            ☰

        </button>


        <!-- =================================================
             NAVIGATION LINKS
             ================================================= -->

        <div class="virundhu-nav-links"
             id="virundhu-nav-links">


            <!-- Home -->

            <a href="<%= request.getContextPath() %>/restaurants"
               class="virundhu-nav-link">

                Home

            </a>


            <!-- Restaurants -->

            <a href="<%= request.getContextPath() %>/restaurants"
               class="virundhu-nav-link">

                Restaurants

            </a>


           


            <!-- Orders -->

            <a href="#"
               class="virundhu-nav-link">

                Orders

            </a>


            <!-- Cart -->

            <% if (isMenuPage) { %>

                <a href="<%= request.getContextPath() %>/cart"
                   class="virundhu-cart-link">

                    🛒Cart

                    <span id="cart-count">
                        <%= navbarCartCount %>
                    </span>

                </a>

            <% } %>


            <!-- Login -->

            <a href="#"
               class="virundhu-login-btn">

                Login

            </a>


        </div>

    </div>

</nav>


<!-- =====================================================
     MOBILE MENU JAVASCRIPT
     ===================================================== -->

<script>

    const virundhuMenuToggle =
        document.getElementById("virundhu-menu-toggle");

    const virundhuNavLinks =
        document.getElementById("virundhu-nav-links");


    if (virundhuMenuToggle && virundhuNavLinks) {

        virundhuMenuToggle.addEventListener(
            "click",
            function () {

                virundhuNavLinks.classList.toggle("active");

            }
        );

    }

</script>