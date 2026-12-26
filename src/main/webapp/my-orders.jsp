
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Order" %>

<%
    List<Order> orders =
        (List<Order>) request.getAttribute("orders");

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Orders | Virundhu</title>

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

        .orders-container {
            max-width: 1100px;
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

        .orders-list {
            display: grid;
            gap: 20px;
        }

        .order-card {
            background: #fff;
            border: 1px solid #eee;
            border-radius: 16px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.04);
            transition: 0.3s;
        }

        .order-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.07);
        }

        .order-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            padding-bottom: 18px;
            border-bottom: 1px solid #eee;
        }

        .order-number {
            font-size: 18px;
            font-weight: 600;
        }

        .order-status {
            background: #fff0e9;
            color: #e85d25;
            padding: 7px 15px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }

        .order-details {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
            padding: 22px 0;
        }

        .detail-label {
            display: block;
            color: #888;
            font-size: 12px;
            margin-bottom: 5px;
        }

        .detail-value {
            font-size: 16px;
            font-weight: 600;
        }

        .view-details-btn {
            display: inline-block;
            background: #FF6B35;
            color: white;
            text-decoration: none;
            padding: 11px 22px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .view-details-btn:hover {
            background: #e85d25;
            transform: translateY(-2px);
        }
        
        .track-order-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 11px 20px;
    background: #FF6B35;
    color: #fff;
    border: 1px solid #FF6B35;
    border-radius: 9px;
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
    transition: all 0.3s ease;
}

.track-order-btn:hover {
    background: #e95725;
    border-color: #e95725;
    transform: translateY(-2px);
}

        .empty-orders {
            text-align: center;
            background: #fff;
            border: 1px solid #eee;
            border-radius: 16px;
            padding: 60px 20px;
        }

        .empty-orders h2 {
            font-size: 22px;
            margin-bottom: 10px;
        }

        .empty-orders p {
            color: #777;
            margin-bottom: 22px;
        }

        .browse-btn {
            display: inline-block;
            background: #FF6B35;
            color: white;
            text-decoration: none;
            padding: 12px 25px;
            border-radius: 8px;
            font-weight: 600;
            transition: 0.3s;
        }

        .browse-btn:hover {
            background: #e85d25;
            transform: translateY(-2px);
        }

        @media (max-width: 650px) {
            .page-heading h1 {
                font-size: 24px;
            }

            .order-card {
                padding: 18px;
            }

            .order-details {
                align-items: flex-start;
                flex-direction: column;
            }

            .view-details-btn {
                width: 100%;
                text-align: center;
            }
        }
    </style>
</head>

<body>

    <%@ include file="navbar.jsp" %>

    <main class="orders-container">

        <div class="page-heading">
            <h1>My Orders</h1>
            <p>View and manage your Virundhu orders.</p>
        </div>

        <% if (orders != null && !orders.isEmpty()) { %>

            <div class="orders-list">

                <% for (Order order : orders) { %>

                    <div class="order-card">

                        <div class="order-top">

                            <div class="order-number">
                                Order #<%= order.getOrderId() %>
                            </div>

                            <span class="order-status">
                                <%= order.getStatus() != null
                                    ? order.getStatus()
                                    : "Processing" %>
                            </span>

                        </div>

                        <div class="order-details">

                            <div>
                                <span class="detail-label">
                                    Order ID
                                </span>

                                <span class="detail-value">
                                    #<%= order.getOrderId() %>
                                </span>
                            </div>

                            <div>
                                <span class="detail-label">
                                    Total Amount
                                </span>

                                <span class="detail-value">
                                    ₹<%= String.format("%.2f",
                                        order.getTotalAmount()) %>
                                </span>
                            </div>

                            <div>
                                <a class="view-details-btn"
                                   href="<%= contextPath %>/orderDetails?orderId=<%= order.getOrderId() %>">
                                    View Order Details
                                </a>
	                                <a class="track-order-btn"
	   href="<%= contextPath %>/orderTracking?orderId=<%= order.getOrderId() %>">
	    Track Order
</a>
                            </div>

                        </div>

                    </div>

                <% } %>

            </div>

        <% } else { %>

            <div class="empty-orders">

                <h2>No Orders Yet!</h2>

                <p>
                    You haven't placed any orders.
                    Explore restaurants and order your favourite food.
                </p>

                <a href="<%= contextPath %>/restaurants"
                   class="browse-btn">
                    Explore Restaurants
                </a>

            </div>

        <% } %>

    </main>

</body>
</html>
