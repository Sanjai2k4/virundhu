<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Restaurant" %>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Virundhu - Restaurants</title>


    <!-- =====================================================
         GOOGLE FONT
         ===================================================== -->

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">


    <style>

        /* =====================================================
           GLOBAL
           ===================================================== */

        * {
            box-sizing: border-box;
        }


        html {
            scroll-behavior: smooth;
        }


        body {
            margin: 0;

            font-family: "Poppins", Arial, sans-serif;

            background:
                linear-gradient(
                    180deg,
                    #fffaf5 0%,
                    #ffffff 45%,
                    #fffaf5 100%
                );

            color: #171717;
        }


        /* =====================================================
           HERO BANNER
           NO IMAGE
           ===================================================== */

        .restaurant-hero {

            width: 92%;

            max-width: 1400px;

            min-height: 620px;

            margin: 28px auto 0;

            position: relative;

            display: flex;

            align-items: center;

            overflow: hidden;

            border-radius: 30px;

            /*
             * Attractive gradient background
             */

            background:

                radial-gradient(
                    circle at 85% 20%,
                    rgba(255, 123, 24, 0.35),
                    transparent 28%
                ),

                radial-gradient(
                    circle at 80% 80%,
                    rgba(255, 107, 0, 0.22),
                    transparent 30%
                ),

                radial-gradient(
                    circle at 15% 85%,
                    rgba(255, 180, 70, 0.18),
                    transparent 25%
                ),

                linear-gradient(
                    125deg,
                    #111111 0%,
                    #181818 40%,
                    #24201d 70%,
                    #302017 100%
                );

            box-shadow:
                0 25px 60px rgba(0, 0, 0, 0.18);
        }


        /* =====================================================
           DECORATIVE GLOW CIRCLES
           ===================================================== */

        .restaurant-hero::before {

            content: "";

            position: absolute;

            width: 420px;

            height: 420px;

            right: -120px;

            top: -130px;

            border-radius: 50%;

            background:
                radial-gradient(
                    circle,
                    rgba(255, 107, 0, 0.45) 0%,
                    rgba(255, 107, 0, 0.15) 35%,
                    transparent 70%
                );

            filter: blur(8px);

            pointer-events: none;
        }


        .restaurant-hero::after {

            content: "";

            position: absolute;

            width: 300px;

            height: 300px;

            left: -130px;

            bottom: -140px;

            border-radius: 50%;

            background:
                radial-gradient(
                    circle,
                    rgba(255, 180, 80, 0.25),
                    transparent 70%
                );

            filter: blur(10px);

            pointer-events: none;
        }


        /* =====================================================
           HERO DECORATIVE FOOD ICONS
           ===================================================== */

        .hero-decoration {

            position: absolute;

            right: 8%;

            top: 50%;

            transform: translateY(-50%);

            width: 390px;

            height: 390px;

            border-radius: 50%;

            border:
                1px solid rgba(255, 255, 255, 0.08);

            background:
                radial-gradient(
                    circle,
                    rgba(255, 107, 0, 0.20),
                    rgba(255, 107, 0, 0.04) 55%,
                    transparent 70%
                );

            box-shadow:
                0 0 100px rgba(255, 107, 0, 0.12);

            pointer-events: none;
        }


        .hero-decoration::before {

            content: "🍛";

            position: absolute;

            top: 65px;

            left: 65px;

            width: 90px;

            height: 90px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 50%;

            background: rgba(255, 255, 255, 0.07);

            border:
                1px solid rgba(255, 255, 255, 0.12);

            font-size: 42px;

            animation:
                floatFood 4s ease-in-out infinite;
        }


        .hero-decoration::after {

            content: "🍕";

            position: absolute;

            right: 55px;

            bottom: 65px;

            width: 90px;

            height: 90px;

            display: flex;

            align-items: center;

            justify-content: center;

            border-radius: 50%;

            background: rgba(255, 255, 255, 0.07);

            border:
                1px solid rgba(255, 255, 255, 0.12);

            font-size: 42px;

            animation:
                floatFood 4s ease-in-out infinite 1.2s;
        }


        @keyframes floatFood {

            0%,
            100% {
                transform: translateY(0);
            }

            50% {
                transform: translateY(-12px);
            }

        }


        /* =====================================================
           HERO CONTENT
           ===================================================== */

        .hero-content {

            position: relative;

            z-index: 3;

            width: 60%;

            max-width: 760px;

            padding: 55px;
        }


        /* =====================================================
           SMALL HERO TEXT
           ===================================================== */

        .hero-small-text {

            display: inline-block;

            margin-bottom: 18px;

            color: #ffffff;

            font-size: 12px;

            font-weight: 600;

            letter-spacing: 4px;

            text-transform: uppercase;
        }


        .hero-dot {

            color: #ff6b00;

            margin: 0 3px;
        }


        /* =====================================================
           HERO HEADING
           ===================================================== */

        .restaurant-hero h1 {

            margin: 0;

            color: #ffffff;

            font-size: clamp(
                46px,
                5.5vw,
                78px
            );

            line-height: 1.02;

            font-weight: 800;

            letter-spacing: -3px;
        }


        .restaurant-hero h1 span {

            display: block;

            color: #ff7518;

            font-style: italic;

            text-shadow:
                0 8px 30px rgba(255, 107, 0, 0.20);
        }


        /* =====================================================
           HERO DESCRIPTION
           ===================================================== */

        .restaurant-hero p {

            margin: 24px 0 30px;

            max-width: 570px;

            color: #dddddd;

            font-size: 15px;

            line-height: 1.7;
        }


        /* =====================================================
           SEARCH BOX
           ===================================================== */

        .restaurant-search {

            width: 100%;

            max-width: 700px;

            min-height: 65px;

            display: flex;

            align-items: center;

            padding: 5px;

            background: #ffffff;

            border-radius: 50px;

            box-shadow:
                0 15px 40px rgba(0, 0, 0, 0.30);

            transition:
                box-shadow 0.3s ease,
                transform 0.3s ease;
        }


        .restaurant-search:focus-within {

            transform: translateY(-2px);

            box-shadow:
                0 18px 45px rgba(255, 107, 0, 0.25);
        }


        .search-icon {

            width: 50px;

            display: flex;

            align-items: center;

            justify-content: center;

            color: #ff6b00;

            font-size: 22px;
        }


        .restaurant-search input {

            flex: 1;

            min-width: 0;

            height: 54px;

            border: none;

            outline: none;

            background: transparent;

            color: #222222;

            font-family: inherit;

            font-size: 14px;
        }


        .restaurant-search input::placeholder {

            color: #929292;
        }


        .search-button {

            height: 54px;

            padding: 0 28px;

            border: none;

            border-radius: 50px;

            background:
                linear-gradient(
                    135deg,
                    #ff7a00,
                    #ff5a00
                );

            color: #ffffff;

            font-family: inherit;

            font-size: 14px;

            font-weight: 700;

            cursor: pointer;

            transition:
                transform 0.25s ease,
                box-shadow 0.25s ease;
        }


        .search-button:hover {

            transform: translateY(-2px);

            box-shadow:
                0 8px 22px rgba(
                    255,
                    107,
                    0,
                    0.35
                );
        }


        /* =====================================================
           CATEGORY SECTION
           ===================================================== */

        .category-section {

            width: 92%;

            max-width: 1400px;

            margin: 42px auto 0;
        }


        .section-heading {

            display: flex;

            align-items: center;

            justify-content: space-between;

            gap: 15px;

            margin-bottom: 18px;
        }


        .section-heading h2 {

            margin: 0;

            font-size: 25px;

            font-weight: 700;
        }


        .section-heading p {

            margin: 0;

            color: #888888;

            font-size: 13px;
        }


        /* =====================================================
           CATEGORY LIST
           ===================================================== */

        .category-list {

            display: flex;

            gap: 13px;

            overflow-x: auto;

            padding: 4px 2px 12px;

            scrollbar-width: thin;
        }


        .category-btn {

            flex: 0 0 auto;

            min-width: 110px;

            padding: 12px 17px;

            border: 1px solid #eeeeee;

            border-radius: 50px;

            background: #ffffff;

            color: #444444;

            font-family: inherit;

            font-size: 13px;

            font-weight: 600;

            cursor: pointer;

            transition:
                all 0.25s ease;
        }


        .category-btn:hover {

            border-color: #ff6b00;

            color: #ff6b00;

            transform: translateY(-2px);
        }


        .category-btn.active {

            border-color: #ff6b00;

            background:
                linear-gradient(
                    135deg,
                    #ff7a00,
                    #ff5a00
                );

            color: #ffffff;

            box-shadow:
                0 7px 18px rgba(
                    255,
                    107,
                    0,
                    0.20
                );
        }


        /* =====================================================
           RESTAURANTS SECTION
           ===================================================== */

        .restaurants-section {

            width: 92%;

            max-width: 1400px;

            margin: 42px auto 80px;
        }


        .restaurants-heading {

            margin-bottom: 23px;
        }


        .restaurants-heading h2 {

            margin: 0 0 5px;

            font-size: 28px;

            font-weight: 700;
        }


        .restaurants-heading p {

            margin: 0;

            color: #777777;

            font-size: 14px;
        }


        /* =====================================================
           RESTAURANT GRID
           ===================================================== */

        .restaurant-grid {

            display: grid;

            grid-template-columns:
                repeat(4, minmax(0, 1fr));

            gap: 24px;
        }


        /* =====================================================
           RESTAURANT CARD
           ===================================================== */

        .restaurant-card {

            position: relative;

            overflow: hidden;

            background: #ffffff;

            border: 1px solid #eeeeee;

            border-radius: 18px;

            box-shadow:
                0 5px 20px rgba(
                    0,
                    0,
                    0,
                    0.04
                );

            transition:
                transform 0.3s ease,
                box-shadow 0.3s ease,
                border-color 0.3s ease;
        }


        .restaurant-card:hover {

            transform: translateY(-7px);

            border-color: #f5d2b8;

            box-shadow:
                0 18px 40px rgba(
                    0,
                    0,
                    0,
                    0.11
                );
        }


        /* =====================================================
           RESTAURANT IMAGE
           ===================================================== */

        .restaurant-image-wrapper {

            width: 100%;

            height: 210px;

            position: relative;

            overflow: hidden;

            background:
                linear-gradient(
                    135deg,
                    #2a2a2a,
                    #ff6b00
                );
        }


        .restaurant-image {

            width: 100%;

            height: 100%;

            display: block;

            object-fit: cover;

            transition:
                transform 0.45s ease;
        }


        .restaurant-card:hover
        .restaurant-image {

            transform: scale(1.07);
        }


        /* =====================================================
           OFFER BADGE
           ===================================================== */

        .offer-badge {

            position: absolute;

            left: 12px;

            bottom: 12px;

            padding: 7px 11px;

            border-radius: 7px;

            background: #171717;

            color: #ffffff;

            font-size: 11px;

            font-weight: 600;
        }


        /* =====================================================
           FAVOURITE
           ===================================================== */

        .favorite-button {

            position: absolute;

            top: 12px;

            right: 12px;

            width: 40px;

            height: 40px;

            display: flex;

            align-items: center;

            justify-content: center;

            border: none;

            border-radius: 50%;

            background:
                rgba(
                    255,
                    255,
                    255,
                    0.95
                );

            color: #333333;

            font-size: 20px;

            cursor: pointer;

            box-shadow:
                0 5px 15px rgba(
                    0,
                    0,
                    0,
                    0.12
                );

            transition:
                transform 0.2s ease,
                color 0.2s ease,
                background-color 0.2s ease;
        }


        .favorite-button:hover {

            transform: scale(1.1);

            background: #fff0e4;

            color: #ff6b00;
        }


        /* =====================================================
           CARD CONTENT
           ===================================================== */

        .restaurant-content {

            padding: 17px;
        }


        .restaurant-name-row {

            display: flex;

            align-items: flex-start;

            justify-content: space-between;

            gap: 10px;
        }


        .restaurant-name {

            margin: 0;

            color: #171717;

            font-size: 18px;

            font-weight: 700;

            line-height: 1.3;
        }


        /* =====================================================
           RATING
           ===================================================== */

        .rating {

            flex: 0 0 auto;

            padding: 5px 8px;

            border-radius: 7px;

            background: #159447;

            color: #ffffff;

            font-size: 11px;

            font-weight: 700;
        }


        /* =====================================================
           CUISINE
           ===================================================== */

        .cuisine {

            margin: 9px 0 5px;

            overflow: hidden;

            color: #777777;

            font-size: 13px;

            white-space: nowrap;

            text-overflow: ellipsis;
        }


        /* =====================================================
           LOCATION
           ===================================================== */

        .restaurant-location {

            margin: 0;

            overflow: hidden;

            color: #999999;

            font-size: 12px;

            white-space: nowrap;

            text-overflow: ellipsis;
        }


        /* =====================================================
           RESTAURANT INFO
           ===================================================== */

        .restaurant-info {

            display: flex;

            align-items: center;

            gap: 8px;

            margin-top: 14px;

            padding-top: 13px;

            border-top: 1px solid #eeeeee;

            color: #555555;

            font-size: 12px;

            font-weight: 500;
        }


        /* =====================================================
           VIEW MENU
           ===================================================== */

        .view-menu-button {

            display: block;

            width: 100%;

            margin-top: 14px;

            padding: 11px;

            border-radius: 10px;

            background: #fff0e4;

            color: #ff6b00;

            text-align: center;

            text-decoration: none;

            font-size: 13px;

            font-weight: 700;

            transition:
                background-color 0.25s ease,
                color 0.25s ease,
                transform 0.25s ease;
        }


        .view-menu-button:hover {

            background: #ff6b00;

            color: #ffffff;

            transform: translateY(-1px);
        }


        /* =====================================================
           NO RESULTS
           ===================================================== */

        .no-results {

            display: none;

            padding: 55px 20px;

            text-align: center;

            color: #777777;
        }


        .no-results-icon {

            margin-bottom: 10px;

            font-size: 45px;
        }


        .no-results h3 {

            margin: 0 0 5px;

            color: #333333;
        }


        .no-results p {

            margin: 0;

            font-size: 14px;
        }


        /* =====================================================
           TABLET
           ===================================================== */

        @media (max-width: 1100px) {

            .restaurant-grid {

                grid-template-columns:
                    repeat(3, minmax(0, 1fr));
            }


            .hero-decoration {

                right: 3%;

                width: 320px;

                height: 320px;
            }

        }


        /* =====================================================
           SMALL TABLET
           ===================================================== */

        @media (max-width: 800px) {

            .restaurant-hero {

                width: 94%;

                min-height: 570px;
            }


            .hero-content {

                width: 100%;

                padding: 40px 30px;
            }


            .hero-decoration {

                right: -100px;

                top: 55%;

                width: 300px;

                height: 300px;

                opacity: 0.45;
            }


            .restaurant-grid {

                grid-template-columns:
                    repeat(2, minmax(0, 1fr));

                gap: 18px;
            }

        }


        /* =====================================================
           MOBILE
           ===================================================== */

        @media (max-width: 550px) {

            .restaurant-hero {

                min-height: 540px;

                border-radius: 20px;
            }


            .hero-content {

                padding: 30px 20px;
            }


            .hero-small-text {

                font-size: 9px;

                letter-spacing: 2px;
            }


            .restaurant-hero h1 {

                font-size: 42px;

                letter-spacing: -1px;
            }


            .restaurant-hero p {

                font-size: 13px;

                line-height: 1.6;
            }


            .restaurant-search {

                min-height: 58px;
            }


            .search-icon {

                width: 40px;

                font-size: 18px;
            }


            .restaurant-search input {

                height: 48px;

                font-size: 12px;
            }


            .search-button {

                height: 48px;

                padding: 0 17px;

                font-size: 12px;
            }


            .hero-decoration {

                right: -150px;

                top: 55%;

                width: 280px;

                height: 280px;

                opacity: 0.3;
            }


            .restaurant-grid {

                grid-template-columns: 1fr;

                gap: 20px;
            }


            .restaurant-image-wrapper {

                height: 220px;
            }


            .restaurants-heading h2 {

                font-size: 23px;
            }

        }

    </style>

</head>


<body>


    <!-- =====================================================
         NAVBAR
         ===================================================== -->

    <jsp:include page="navbar.jsp" />


    <!-- =====================================================
         HERO
         ===================================================== -->

    <section class="restaurant-hero">


        <!-- Decorative background circle -->

        <div class="hero-decoration"></div>


        <div class="hero-content">


            <div class="hero-small-text">

                REAL FOOD

                <span class="hero-dot">•</span>

                REAL FLAVOURS

                <span class="hero-dot">•</span>

                RIGHT TO YOUR DOOR

            </div>


            <h1>

                Good Food

                <span>
                    Good Mood
                </span>

            </h1>


            <p>

                Explore the best restaurants near you and
                order your favourite food from Virundhu.

            </p>


            <!-- =================================================
                 SEARCH
                 ================================================= -->

            <div class="restaurant-search">


                <span class="search-icon">
                    📍
                </span>


                <input
                    type="text"
                    id="restaurantSearch"
                    placeholder="Search restaurants or cuisine..."
                    autocomplete="off">


                <button
                    type="button"
                    class="search-button"
                    onclick="searchRestaurants()">

                    🔎 Search

                </button>


            </div>


        </div>


    </section>


    <!-- =====================================================
         CATEGORY SECTION
         ===================================================== -->

    <section class="category-section">


        <div class="section-heading">

            <h2>
                What are you craving?
            </h2>

            <p>
                Explore by cuisine
            </p>

        </div>


        <div class="category-list">


            <button
                type="button"
                class="category-btn active"
                onclick="filterCategory('all', this)">

                🍽️ All

            </button>


            <button
                type="button"
                class="category-btn"
                onclick="filterCategory('biryani', this)">

                🍛 Biryani

            </button>


            <button
                type="button"
                class="category-btn"
                onclick="filterCategory('south indian', this)">

                🥘 South Indian

            </button>


            <button
                type="button"
                class="category-btn"
                onclick="filterCategory('north indian', this)">

                🫓 North Indian

            </button>


            <button
                type="button"
                class="category-btn"
                onclick="filterCategory('chinese', this)">

                🥡 Chinese

            </button>


            <button
                type="button"
                class="category-btn"
                onclick="filterCategory('pizza', this)">

                🍕

                Pizza

            </button>


            <button
                type="button"
                class="category-btn"
                onclick="filterCategory('dessert', this)">

                🍰 Desserts

            </button>


            <button
                type="button"
                class="category-btn"
                onclick="filterCategory('street', this)">

                🌮 Street Food

            </button>


        </div>

    </section>


    <!-- =====================================================
         RESTAURANTS
         ===================================================== -->

    <section class="restaurants-section">


        <div class="restaurants-heading">

            <h2>
                Top restaurants near you
            </h2>

            <p>
                Handpicked places for your next delicious meal
            </p>

        </div>


        <div
            class="restaurant-grid"
            id="restaurantGrid">


            <%

                List<Restaurant> restaurants =
                    (List<Restaurant>)
                    request.getAttribute("restaurants");


                if (restaurants != null &&
                    !restaurants.isEmpty()) {


                    for (Restaurant restaurant : restaurants) {

            %>


            <article
                class="restaurant-card"

                data-name="<%= restaurant.getName().toLowerCase() %>"

                data-cuisine="<%= restaurant.getCuisineType() != null
                    ? restaurant.getCuisineType().toLowerCase()
                    : "" %>">


                <!-- =================================================
                     RESTAURANT IMAGE
                     ================================================= -->

                <div class="restaurant-image-wrapper">


                    <%

                        String imagePath =
                            restaurant.getImagePath();


                        if (imagePath == null ||
                            imagePath.trim().isEmpty()) {

                            imagePath =
                                "https://via.placeholder.com/800x500/ff6b00/ffffff?text=Virundhu";

                        }

                    %>


                    <img
                        src="<%= imagePath %>"

                        alt="<%= restaurant.getName() %>"

                        class="restaurant-image"

                        onerror="this.onerror=null; this.src='https://via.placeholder.com/800x500/ff6b00/ffffff?text=Virundhu';">


                    <!-- OFFER -->

                    <span class="offer-badge">

                        🎁 Special offers

                    </span>


                    <!-- FAVOURITE -->

                    <button
                        type="button"

                        class="favorite-button"

                        onclick="toggleFavorite(this)"

                        aria-label="Add to favourites">

                        ♡

                    </button>


                </div>


                <!-- =================================================
                     CARD CONTENT
                     ================================================= -->

                <div class="restaurant-content">


                    <div class="restaurant-name-row">


                        <h3 class="restaurant-name">

                            <%= restaurant.getName() %>

                        </h3>


                        <span class="rating">

                            ⭐ <%= restaurant.getRating() %>

                        </span>


                    </div>


                    <p class="cuisine">

                        <%= restaurant.getCuisineType() %>

                    </p>


                    <p class="restaurant-location">

                        📍 <%= restaurant.getAddress() %>

                    </p>


                    <div class="restaurant-info">


                        <span>

                            🕒

                            <%= restaurant.getDeliveryTime() %>

                            mins

                        </span>


                        <span>
                            •
                        </span>


                        <span>

                            🚴 Fast delivery

                        </span>


                    </div>


                    <a
                        href="menu?restaurantId=<%= restaurant.getRestaurantId() %>"

                        class="view-menu-button">

                        View Menu →

                    </a>


                </div>


            </article>


            <%

                    }

                } else {

            %>


                <div style="
                    grid-column: 1 / -1;
                    text-align: center;
                    padding: 60px 20px;
                    color: #777777;
                ">


                    <div style="font-size: 50px;">
                        🍽️
                    </div>


                    <h3>
                        No restaurants available
                    </h3>


                    <p>
                        Please check again later.
                    </p>


                </div>


            <%

                }

            %>


        </div>


        <!-- =================================================
             NO SEARCH RESULTS
             ================================================= -->

        <div
            class="no-results"
            id="noResults">


            <div class="no-results-icon">
                🔎
            </div>


            <h3>
                No restaurants found
            </h3>


            <p>
                Try searching for another restaurant or cuisine.
            </p>


        </div>


    </section>


    <!-- =====================================================
         JAVASCRIPT
         ===================================================== -->

    <script>


        /* =====================================================
           SEARCH
           ===================================================== */

        function searchRestaurants() {

            const searchInput =
                document.getElementById(
                    "restaurantSearch"
                );


            const searchText =
                searchInput.value
                    .toLowerCase()
                    .trim();


            const cards =
                document.querySelectorAll(
                    ".restaurant-card"
                );


            let visibleCount = 0;


            cards.forEach(function(card) {

                const name =
                    card.dataset.name || "";


                const cuisine =
                    card.dataset.cuisine || "";


                if (

                    searchText === "" ||

                    name.includes(searchText) ||

                    cuisine.includes(searchText)

                ) {

                    card.style.display = "";

                    visibleCount++;

                } else {

                    card.style.display = "none";

                }

            });


            showNoResults(visibleCount);

        }


        /* =====================================================
           LIVE SEARCH
           ===================================================== */

        const restaurantSearch =
            document.getElementById(
                "restaurantSearch"
            );


        restaurantSearch.addEventListener(
            "input",
            searchRestaurants
        );


        /* =====================================================
           ENTER KEY
           ===================================================== */

        restaurantSearch.addEventListener(
            "keydown",
            function(event) {

                if (event.key === "Enter") {

                    searchRestaurants();

                }

            }
        );


        /* =====================================================
           CATEGORY FILTER
           ===================================================== */

        function filterCategory(category, button) {

            const buttons =
                document.querySelectorAll(
                    ".category-btn"
                );


            buttons.forEach(function(btn) {

                btn.classList.remove("active");

            });


            button.classList.add("active");


            const cards =
                document.querySelectorAll(
                    ".restaurant-card"
                );


            let visibleCount = 0;


            cards.forEach(function(card) {

                const cuisine =
                    card.dataset.cuisine || "";


                const name =
                    card.dataset.name || "";


                if (

                    category === "all" ||

                    cuisine.includes(category) ||

                    name.includes(category)

                ) {

                    card.style.display = "";

                    visibleCount++;

                } else {

                    card.style.display = "none";

                }

            });


            showNoResults(visibleCount);

        }


        /* =====================================================
           NO RESULTS
           ===================================================== */

        function showNoResults(count) {

            const noResults =
                document.getElementById(
                    "noResults"
                );


            if (count === 0) {

                noResults.style.display = "block";

            } else {

                noResults.style.display = "none";

            }

        }


        /* =====================================================
           FAVOURITE
           ===================================================== */

        function toggleFavorite(button) {

            if (
                button.innerHTML.trim() === "♡"
            ) {

                button.innerHTML = "♥";

                button.style.color = "#ff6b00";

            } else {

                button.innerHTML = "♡";

                button.style.color = "";

            }

        }

    </script>


</body>

</html>