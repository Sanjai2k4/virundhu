
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="com.tap.model.Order" %>

<%
    Order order = (Order) request.getAttribute("order");

    if (order == null) {
        response.sendRedirect(request.getContextPath() + "/myOrders");
        return;
    }

    String status = order.getStatus() == null
            ? "PLACED"
            : order.getStatus().trim().toUpperCase();

    String[] stages = {
        "PLACED",
        "CONFIRMED",
        "PREPARING",
        "OUT_FOR_DELIVERY",
        "DELIVERED"
    };

    String[] labels = {
        "Order Placed",
        "Order Confirmed",
        "Preparing",
        "Out for Delivery",
        "Delivered"
    };

    String[] descriptions = {
        "Your order has been received successfully.",
        "The restaurant has confirmed your order.",
        "Your delicious food is being prepared.",
        "Your order is on its way to you.",
        "Your order has been delivered. Enjoy your meal!"
    };

    int currentStage = -1;

    for (int i = 0; i < stages.length; i++) {
        if (stages[i].equals(status)) {
            currentStage = i;
            break;
        }
    }

    boolean cancelled = status.equals("CANCELLED");
    boolean recognized = currentStage >= 0;

    String currentMessage;

    if (cancelled) {
        currentMessage = "This order has been cancelled.";
    } else if (recognized) {
        currentMessage = descriptions[currentStage];
    } else {
        currentMessage = "Your order status is being checked.";
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Track Order | Virundhu</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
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
    color: #242424;
    min-height: 100vh;
}

/* =================================
   TOP MOVING DELIVERY BANNER
================================= */

.delivery-banner {
    width: 100%;
    height: 120px;
    position: relative;
    overflow: hidden;
    background: linear-gradient(
        90deg,
        #fff0e5,
        #fffaf5,
        #ffe8d8
    );
    border-bottom: 1px solid #ffe0cc;
}

.banner-road {
    position: absolute;
    bottom: 16px;
    left: 0;
    width: 100%;
    border-bottom: 3px dashed rgba(255, 107, 53, 0.35);
}

.banner-scooter {
    position: absolute;
    width: 135px;
    height: 95px;
    top: 5px;
    left: 0;
    object-fit: contain;
    display: block;

    animation: bannerScooterRide 8s linear infinite;

    will-change: transform;
}

@keyframes bannerScooterRide {

    0% {
        transform: translateX(-150px);
    }

    100% {
        transform: translateX(calc(100vw + 150px));
    }

}

/* =================================
   MAIN PAGE
================================= */

.page-container {
    max-width: 850px;
    margin: 45px auto;
    padding: 20px;
}

.tracking-card {
    background: #fff;
    border: 1px solid #f1e8df;
    border-radius: 22px;
    padding: 35px;
    box-shadow: 0 12px 40px rgba(60, 40, 20, .07);
}

/* =================================
   PAGE HEADING
================================= */

.page-heading {
    text-align: center;
    margin-bottom: 35px;
}

.page-heading .tag {
    color: #FF6B35;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 2px;
    text-transform: uppercase;
}

.page-heading h1 {
    font-size: 27px;
    font-weight: 800;
    margin: 8px 0;
}

.page-heading p {
    font-size: 13px;
    color: #888;
}

/* =================================
   ORDER SUMMARY
================================= */

.order-summary {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    padding: 18px;
    border-radius: 13px;
    background: #fff8f2;
    margin-bottom: 35px;
}

.order-id {
    font-size: 13px;
    font-weight: 700;
}

.order-id span {
    color: #FF6B35;
}

.status-badge {
    background: #e7f8ed;
    color: #159b56;
    border-radius: 20px;
    padding: 7px 13px;
    font-size: 11px;
    font-weight: 700;
}

.cancelled-badge {
    background: #fff0f0;
    color: #d83b3b;
}

/* =================================
   TRACKING TIMELINE
================================= */

.timeline {
    position: relative;
    margin: 0 auto;
    max-width: 570px;
}

.timeline-item {
    display: flex;
    gap: 20px;
    min-height: 105px;
    position: relative;
}

.timeline-item:last-child {
    min-height: 65px;
}

.timeline-left {
    width: 55px;
    flex-shrink: 0;
    position: relative;
    display: flex;
    justify-content: center;
}

.timeline-circle {
    width: 38px;
    height: 38px;
    border-radius: 50%;
    background: #f0efed;
    color: #aaa;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 14px;
    font-weight: 700;
    z-index: 2;
    position: relative;
}

/* COMPLETED STAGES */

.timeline-item.completed .timeline-circle {
    background: #22b86b;
    color: white;
}

/* ACTIVE STAGE */

.timeline-item.active .timeline-circle {
    background: #FF6B35;
    color: white;
    box-shadow: 0 0 0 6px #fff0e8;
    animation: activePulse 1.8s infinite;
}

/* TRACKING SCOOTER MARKER */

.timeline-item.active .timeline-circle.scooty-marker {
    width: 65px;
    height: 48px;
    background: transparent;
    box-shadow: none;
    border-radius: 0;
    animation: none;
}

.timeline-scooty {
    width: 65px;
    height: 48px;
    object-fit: contain;
    display: block;
    animation: scootyBounce 1.2s ease-in-out infinite;
}

@keyframes scootyBounce {

    0%, 100% {
        transform: translateY(0);
    }

    50% {
        transform: translateY(-4px);
    }

}

/* TIMELINE CONNECTING LINE */

.timeline-line {
    position: absolute;
    top: 38px;
    bottom: -1px;
    width: 3px;
    background: #eee9e4;
}

.timeline-item.completed .timeline-line {
    background: #22b86b;
}

/* TIMELINE TEXT */

.timeline-content {
    padding-top: 5px;
}

.timeline-content h3 {
    font-size: 14px;
    margin-bottom: 5px;
    color: #aaa;
}

.timeline-content p {
    color: #aaa;
    font-size: 12px;
    line-height: 1.6;
}

.timeline-item.completed .timeline-content h3,
.timeline-item.active .timeline-content h3 {
    color: #242424;
    font-weight: 700;
}

.timeline-item.completed .timeline-content p,
.timeline-item.active .timeline-content p {
    color: #777;
}

/* =================================
   STATUS MESSAGES
================================= */

.cancelled-message,
.unknown-message {
    text-align: center;
    border-radius: 12px;
    padding: 17px;
    margin: 20px 0;
    font-size: 13px;
}

.cancelled-message {
    background: #fff0f0;
    color: #c83232;
}

.unknown-message {
    background: #fff8e8;
    color: #9b711d;
}

/* =================================
   BACK BUTTON
================================= */

.back-button {
    display: flex;
    width: fit-content;
    margin: 30px auto 0;
    padding: 11px 21px;
    border: 1px solid #FF6B35;
    border-radius: 9px;
    text-decoration: none;
    color: #FF6B35;
    font-size: 12px;
    font-weight: 600;
    transition: .3s;
}

.back-button:hover {
    background: #FF6B35;
    color: white;
    transform: translateY(-2px);
}

/* =================================
   ACTIVE PULSE
================================= */

@keyframes activePulse {

    0%, 100% {
        box-shadow: 0 0 0 5px #fff0e8;
    }

    50% {
        box-shadow: 0 0 0 9px #fff0e8;
    }

}

/* =================================
   MOBILE RESPONSIVENESS
================================= */

@media(max-width: 550px) {

    .delivery-banner {
        height: 95px;
    }

    .banner-scooter {
        width: 110px;
        height: 75px;
    }

    .banner-road {
        bottom: 12px;
    }

    .page-container {
        margin: 20px auto;
        padding: 12px;
    }

    .tracking-card {
        padding: 23px 17px;
    }

    .page-heading h1 {
        font-size: 22px;
    }

    .order-summary {
        padding: 13px;
    }

    .timeline-item {
        gap: 12px;
    }

    .timeline-left {
        width: 50px;
    }

    .timeline-item.active .timeline-circle.scooty-marker {
        width: 55px;
        height: 43px;
    }

    .timeline-scooty {
        width: 55px;
        height: 43px;
    }

}

/* =================================
   REDUCED MOTION ACCESSIBILITY
================================= */

@media(prefers-reduced-motion: reduce) {

    .banner-scooter,
    .timeline-scooty,
    .timeline-item.active .timeline-circle {
        animation: none;
    }

    .banner-scooter {
        left: 20px;
        transform: none;
    }

}

</style>
</head>

<body>

<!-- =================================
     TOP MOVING DELIVERY BANNER
================================= -->

<div class="delivery-banner">

    <div class="banner-road"></div>

    <img
        src="<%= request.getContextPath() %>/images/delivery-scooty.png"
        class="banner-scooter"
        alt="Virundhu delivery scooter">

</div>

<!-- =================================
     MAIN TRACKING PAGE
================================= -->

<div class="page-container">

    <div class="tracking-card">

        <!-- PAGE HEADING -->

        <div class="page-heading">

            <div class="tag">
                Virundhu Delivery
            </div>

            <h1>Track Your Order</h1>

            <p>
                Follow your order's journey to your doorstep.
            </p>

        </div>

        <!-- ORDER SUMMARY -->

        <div class="order-summary">

            <div class="order-id">

                Order ID:

                <span>
                    #<%= order.getOrderId() %>
                </span>

            </div>

            <span class="status-badge <%= cancelled ? "cancelled-badge" : "" %>">

                <%= status.replace('_', ' ') %>

            </span>

        </div>

        <!-- CANCELLED STATUS -->

        <% if (cancelled) { %>

            <div class="cancelled-message">

                <strong>Order Cancelled</strong>
                <br>

                <%= currentMessage %>

            </div>

        <!-- UNKNOWN STATUS -->

        <% } else if (!recognized) { %>

            <div class="unknown-message">

                <%= currentMessage %>
                <br>

                Current status:

                <strong>
                    <%= status %>
                </strong>

            </div>

        <!-- ORDER TRACKING TIMELINE -->

        <% } else { %>

            <div class="timeline">

                <% for (int i = 0; i < stages.length; i++) {

                    boolean completed = i < currentStage;
                    boolean active = i == currentStage;

                    String itemClass = "";

                    if (completed) {
                        itemClass = "completed";
                    } else if (active) {
                        itemClass = "active";
                    }

                    boolean showScooty =
                            active && currentStage < stages.length - 1;

                    boolean delivered =
                            active && currentStage == stages.length - 1;

                %>

                    <div class="timeline-item <%= itemClass %>">

                        <!-- TIMELINE LEFT SIDE -->

                        <div class="timeline-left">

                            <div class="timeline-circle <%= showScooty ? "scooty-marker" : "" %>">

                                <% if (showScooty) { %>

                                    <!-- TRACKING SCOOTER IMAGE -->

                                    <img
                                        src="<%= request.getContextPath() %>/images/delivery-scooty12.png"
                                        class="timeline-scooty"
                                        alt="Delivery scooty">

                                <% } else if (completed || delivered) { %>

                                    ✓

                                <% } else { %>

                                    <%= i + 1 %>

                                <% } %>

                            </div>

                            <!-- CONNECTING LINE -->

                            <% if (i < stages.length - 1) { %>

                                <div class="timeline-line"></div>

                            <% } %>

                        </div>

                        <!-- TIMELINE RIGHT SIDE -->

                        <div class="timeline-content">

                            <h3>
                                <%= labels[i] %>
                            </h3>

                            <p>
                                <%= descriptions[i] %>
                            </p>

                        </div>

                    </div>

                <% } %>

            </div>

        <% } %>

        <!-- BACK TO MY ORDERS -->

        <a href="<%= request.getContextPath() %>/myOrders"
           class="back-button">

            ← Back to My Orders

        </a>

    </div>

</div>

</body>
</html>
