
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.tap.model.Order" %>
<%@ page import="com.tap.model.OrderItem" %>
<%@ page import="com.tap.model.Menu" %>

<%
    Order order = (Order) request.getAttribute("order");

    List<OrderItem> orderItems =
        (List<OrderItem>) request.getAttribute("orderItems");

    Map<Integer, Menu> menuDetails =
        (Map<Integer, Menu>) request.getAttribute("menuDetails");

    String contextPath = request.getContextPath();

    if (order == null) {
        response.sendRedirect(contextPath + "/myOrders");
        return;
    }

    if (orderItems == null) {
        orderItems = new java.util.ArrayList<>();
    }

    if (menuDetails == null) {
        menuDetails = new java.util.HashMap<>();
    }

    String paymentStatus = order.getPaymentStatus() != null
        ? order.getPaymentStatus() : "Not available";

    String paymentMode = order.getPaymentMode() != null
        ? order.getPaymentMode() : "Not available";

    String orderStatus = order.getStatus() != null
        ? order.getStatus() : "Processing";
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Order Details | Virundhu</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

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
            color: #242424;
        }

        .details-container {
            max-width: 1000px;
            margin: 45px auto;
            padding: 0 20px;
        }

        .page-heading {
            margin-bottom: 30px;
        }

        .page-heading h1 {
            font-size: 30px;
            font-weight: 700;
        }

        .page-heading p {
            color: #777;
            margin-top: 6px;
        }

        .details-card {
            background: #fff;
            border: 1px solid #eee;
            border-radius: 16px;
            padding: 28px;
            margin-bottom: 22px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.04);
        }

        .section-heading {
            font-size: 19px;
            font-weight: 600;
            margin-bottom: 22px;
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
        }

        .order-id {
            font-size: 20px;
            font-weight: 700;
        }

        .status-badge {
            background: #fff0e9;
            color: #e85d25;
            padding: 8px 17px;
            border-radius: 25px;
            font-size: 13px;
            font-weight: 600;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            margin-top: 22px;
        }

        .info-label {
            display: block;
            color: #888;
            font-size: 12px;
            margin-bottom: 6px;
        }

        .info-value {
            font-size: 15px;
            font-weight: 600;
            overflow-wrap: anywhere;
        }

        .food-item {
            display: flex;
            align-items: center;
            gap: 18px;
            padding: 17px 0;
            border-bottom: 1px solid #eee;
        }

        .food-item:last-child {
            border-bottom: none;
        }

        .food-image {
            width: 85px;
            height: 85px;
            border-radius: 12px;
            object-fit: cover;
            background: #f5f5f5;
            flex-shrink: 0;
        }

        .food-info {
            flex: 1;
            min-width: 0;
        }

        .food-name {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .food-description {
            color: #888;
            font-size: 12px;
            margin-bottom: 7px;
        }

        .food-quantity {
            color: #777;
            font-size: 13px;
        }

        .food-price {
            font-size: 15px;
            font-weight: 600;
            white-space: nowrap;
        }

        .total-section {
            border-top: 1px solid #eee;
            margin-top: 15px;
            padding-top: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .total-label {
            font-size: 17px;
            font-weight: 600;
        }

        .total-amount {
            font-size: 22px;
            font-weight: 700;
            color: #FF6B35;
        }

        .address-box {
            background: #FFF8F3;
            padding: 18px;
            border-radius: 10px;
            line-height: 1.8;
            overflow-wrap: anywhere;
        }

        .payment-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 22px;
        }

        .payment-success {
            color: #228b55;
        }

        .payment-pending {
            color: #e88a20;
        }

        .payment-id {
            word-break: break-all;
            font-size: 13px;
        }

      .back-orders-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 11px 20px;
    background: #fff;
    color: #FF6B35;
    border: 1px solid #FF6B35;
    border-radius: 9px;
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
    transition: all 0.3s ease;
}

.back-orders-btn:hover {
    background: #FF6B35;
    color: #fff;
    transform: translateY(-2px);
}
        .empty-items {
            color: #777;
            text-align: center;
            padding: 20px;
        }

        @media (max-width: 650px) {

            .details-container {
                margin: 30px auto;
            }

            .details-card {
                padding: 19px;
            }

            .page-heading h1 {
                font-size: 24px;
            }

            .info-grid,
            .payment-grid {
                grid-template-columns: 1fr;
            }

            .food-item {
                flex-wrap: wrap;
            }

            .food-image {
                width: 70px;
                height: 70px;
            }

            .food-price {
                width: 100%;
                padding-left: 88px;
            }

            .total-amount {
                font-size: 19px;
            }
        }

    </style>

</head>

<body>

    <%@ include file="navbar.jsp" %>

    <main class="details-container">

        <div class="page-heading">

            <h1>Order Details</h1>

            <p>
                Here are the complete details of your Virundhu order.
            </p>

        </div>

        <!-- ORDER INFORMATION -->

        <section class="details-card">

            <div class="order-header">

                <div class="order-id">
                    Order #<%= order.getOrderId() %>
                </div>

                <span class="status-badge">
                    <%= orderStatus %>
                </span>

            </div>

            <div class="info-grid">

                <div>
                    <span class="info-label">
                        Order ID
                    </span>

                    <span class="info-value">
                        #<%= order.getOrderId() %>
                    </span>
                </div>

                <div>
                    <span class="info-label">
                        Restaurant ID
                    </span>

                    <span class="info-value">
                        <%= order.getRestaurantId() %>
                    </span>
                </div>

            </div>

        </section>


        <!-- ORDERED FOOD ITEMS -->

        <section class="details-card">

            <h2 class="section-heading">
                Ordered Items
            </h2>

            <% if (!orderItems.isEmpty()) { %>

                <% for (OrderItem item : orderItems) {

                    Menu menu = menuDetails.get(item.getMenuId());

                    String imagePath = menu != null
                        ? menu.getImagePath() : null;

                    String imageUrl = null;

                    if (imagePath != null && !imagePath.trim().isEmpty()) {

                        imagePath = imagePath.trim();

                        if (imagePath.startsWith("http://")
                                || imagePath.startsWith("https://")) {

                            imageUrl = imagePath;

                        } else if (imagePath.startsWith("/")) {

                            imageUrl = contextPath + imagePath;

                        } else {

                            imageUrl = contextPath + "/" + imagePath;
                        }
                    }
                %>

                    <div class="food-item">

                        <% if (imageUrl != null) { %>

                            <img class="food-image"
                                 src="<%= imageUrl %>"
                                 alt="Food image">

                        <% } else { %>

                            <div class="food-image"></div>

                        <% } %>

                        <div class="food-info">

                            <div class="food-name">

                                <%= menu != null
                                    ? menu.getItemName()
                                    : "Food item" %>

                            </div>

                            <% if (menu != null
                                    && menu.getDescription() != null) { %>

                                <div class="food-description">
                                    <%= menu.getDescription() %>
                                </div>

                            <% } %>

                            <div class="food-quantity">
                                Quantity: <%= item.getQuantity() %>
                            </div>

                        </div>

                        <div class="food-price">

                            ₹<%= String.format("%.2f",
                                item.getPrice() * item.getQuantity()) %>

                        </div>

                    </div>

                <% } %>

            <% } else { %>

                <div class="empty-items">
                    No food items found for this order.
                </div>

            <% } %>

            <div class="total-section">

                <span class="total-label">
                    Total Amount
                </span>

                <span class="total-amount">
                    ₹<%= String.format("%.2f",
                        order.getTotalAmount()) %>
                </span>

            </div>

        </section>


        <!-- DELIVERY ADDRESS -->

        <section class="details-card">

            <h2 class="section-heading">
                Delivery Address
            </h2>

            <div class="address-box">

                <%= order.getAddress() != null
                    ? order.getAddress()
                    : "Delivery address not available" %>

            </div>

        </section>


        <!-- PAYMENT INFORMATION -->

        <section class="details-card">

            <h2 class="section-heading">
                Payment Information
            </h2>

            <div class="payment-grid">

                <div>

                    <span class="info-label">
                        Payment Method
                    </span>

                    <span class="info-value">
                        <%= paymentMode %>
                    </span>

                </div>

                <div>

                    <span class="info-label">
                        Payment Status
                    </span>

                    <span class="info-value
                        <%= paymentStatus.equalsIgnoreCase("Paid")
                            ? "payment-success" : "payment-pending" %>">

                        <%= paymentStatus %>

                    </span>

                </div>

                <% if (order.getRazorpayPaymentId() != null
                        && !order.getRazorpayPaymentId().trim().isEmpty()) { %>

                    <div>

                        <span class="info-label">
                            Razorpay Payment ID
                        </span>

                        <span class="info-value payment-id">
                            <%= order.getRazorpayPaymentId() %>
                        </span>

                    </div>

                <% } %>

            </div>

        </section>


        <!-- BACK BUTTON -->

       <a href="<%= request.getContextPath() %>/myOrders"
   class="back-orders-btn">
    ← Back to My Orders
</a>

    </main>

</body>
</html>
