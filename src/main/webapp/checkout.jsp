
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ page import="com.tap.model.Cart" %>
<%@ page import="com.tap.model.CartItem" %>
<%@ page import="java.util.List" %>

<%
    Cart cart = (Cart) session.getAttribute("cart");

    if (cart == null || cart.getItems().isEmpty()) {
        response.sendRedirect("cart");
        return;
    }

    List<CartItem> items = cart.getItems();
    double total = cart.getTotal();
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Checkout - Virundhu</title>

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Pacifico&family=Poppins:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- Razorpay Checkout Script -->
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: #fff7ef;
            color: #222;
        }

        .checkout-container {
            width: 90%;
            max-width: 1100px;
            margin: 40px auto;
        }

        .page-title {
            text-align: center;
            margin-bottom: 35px;
        }

        .page-title h1 {
            margin: 0;
            font-size: 36px;
            color: #ff6b00;
        }

        .page-title p {
            margin-top: 8px;
            color: #777;
        }

        .checkout-layout {
            display: grid;
            grid-template-columns: 1.4fr 1fr;
            gap: 30px;
        }

        .checkout-card {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
        }

        .checkout-card h2 {
            margin-top: 0;
            margin-bottom: 25px;
            color: #222;
            font-size: 24px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
        }

        .form-group input,
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 13px 15px;
            border: 1px solid #ddd;
            border-radius: 10px;
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            outline: none;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            border-color: #ff6b00;
        }

        .form-group textarea {
            min-height: 110px;
            resize: vertical;
        }

        .payment-options {
            display: flex;
            gap: 12px;
            flex-direction: column;
        }

        .payment-option {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 14px;
            border: 1px solid #ddd;
            border-radius: 10px;
            cursor: pointer;
        }

        .payment-option:hover {
            border-color: #ff6b00;
        }

        .payment-option input {
            accent-color: #ff6b00;
        }

        .order-item {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px 0;
            border-bottom: 1px solid #eee;
        }

        .order-item:last-child {
            border-bottom: none;
        }

        .item-image {
            width: 65px;
            height: 65px;
            border-radius: 10px;
            object-fit: cover;
        }

        .item-details {
            flex: 1;
        }

        .item-name {
            font-weight: 600;
            margin-bottom: 5px;
        }

        .item-quantity {
            font-size: 13px;
            color: #777;
        }

        .item-price {
            font-weight: 600;
            color: #ff6b00;
        }

        .total-section {
            border-top: 2px solid #eee;
            margin-top: 20px;
            padding-top: 20px;
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
        }

        .total-row.final {
            font-size: 22px;
            font-weight: 700;
            color: #ff6b00;
            margin-top: 15px;
        }

        .place-order-button {
            width: 100%;
            margin-top: 25px;
            padding: 15px;
            border: none;
            border-radius: 12px;
            background: linear-gradient(135deg, #ff6b00, #ff9500);
            color: white;
            font-size: 17px;
            font-weight: 600;
            font-family: 'Poppins', sans-serif;
            cursor: pointer;
            transition: 0.3s;
        }

        .place-order-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(255, 107, 0, 0.25);
        }

        .place-order-button:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .back-cart {
            display: inline-block;
            margin-bottom: 30px;
            color: #ff6b00;
            text-decoration: none;
            font-weight: 700;
        }

        .back-cart:hover {
            text-decoration: underline;
        }

        @media (max-width: 800px) {

            .checkout-layout {
                grid-template-columns: 1fr;
            }

            .checkout-container {
                width: 94%;
            }

            .page-title h1 {
                font-size: 30px;
            }

        }
        /* =========================================
   LOGIN REQUIRED POPUP
========================================= */

.login-popup-overlay {
    display: none;
    position: fixed;
    inset: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.6);
    backdrop-filter: blur(5px);
    z-index: 99999;

    align-items: center;
    justify-content: center;

    padding: 20px;
}

.login-popup-overlay.active {
    display: flex;
}

.login-popup {
    position: relative;
    width: 100%;
    max-width: 430px;
    background: #ffffff;
    border-radius: 22px;
    padding: 35px 30px;
    text-align: center;

    box-shadow: 0 15px 50px rgba(0, 0, 0, 0.2);

    animation: popupAppear 0.3s ease;
}

@keyframes popupAppear {
    from {
        opacity: 0;
        transform: translateY(25px) scale(0.95);
    }

    to {
        opacity: 1;
        transform: translateY(0) scale(1);
    }
}

.login-popup-close {
    position: absolute;
    top: 15px;
    right: 18px;
    border: none;
    background: transparent;
    font-size: 25px;
    color: #777;
    cursor: pointer;
}

.login-popup-icon {
    width: 75px;
    height: 75px;
    margin: 0 auto 18px;

    display: flex;
    align-items: center;
    justify-content: center;

    background: #fff0e3;
    border-radius: 50%;

    font-size: 35px;
}

.login-popup h2 {
    color: #ff6b00;
    font-size: 27px;
    margin: 0 0 8px;
}

.login-popup h3 {
    color: #222;
    font-size: 19px;
    margin: 0 0 12px;
}

.login-popup p {
    color: #777;
    font-size: 14px;
    line-height: 1.7;
    margin-bottom: 25px;
}

.login-popup-btn {
    display: block;
    width: 100%;
    padding: 13px;
    margin-top: 12px;

    border-radius: 12px;
    font-family: 'Poppins', sans-serif;
    font-size: 15px;
    font-weight: 600;

    text-decoration: none;
    cursor: pointer;
    transition: 0.3s;
}

.login-popup-login {
    background: linear-gradient(135deg, #ff6b00, #ff9500);
    color: white;
    border: none;
}

.login-popup-login:hover {
    transform: translateY(-2px);
    box-shadow: 0 7px 18px rgba(255, 107, 0, 0.3);
}

.login-popup-signup {
    background: white;
    color: #ff6b00;
    border: 1px solid #ff6b00;
}

.login-popup-signup:hover {
    background: #fff3e8;
    transform: translateY(-2px);
}

.login-popup-note {
    display: block;
    margin-top: 20px;
    font-size: 12px;
    color: #999;
}

@media (max-width: 480px) {
    .login-popup {
        padding: 30px 20px;
    }

    .login-popup h2 {
        font-size: 23px;
    }
}

    </style>

</head>

<body>

    <!-- NAVBAR -->
    <jsp:include page="navbar.jsp" />

    <div class="checkout-container">

        <!-- BACK TO CART -->
        <a href="cart" class="back-cart">
            &#8592; Back to Cart
        </a>

        <!-- PAGE TITLE -->
        <div class="page-title">

            <h1>Checkout</h1>

            <p>
                Complete your order with Virundhu
            </p>

        </div>

        <div class="checkout-layout">

            <!-- DELIVERY DETAILS -->

            <div class="checkout-card">

                <h2>Delivery Details</h2>

                <form id="checkoutForm"
                      action="<%= request.getContextPath() %>/placeOrder"
                      method="post">

                    <div class="form-group">

                        <label for="address">
                            Delivery Address
                        </label>

                        <textarea
                            id="address"
                            name="address"
                            placeholder="Enter your complete delivery address"
                            required></textarea>

                    </div>

                    <h2>Payment Method</h2>

                    <div class="payment-options">

                        <!-- CASH ON DELIVERY -->

                        <label class="payment-option">

                            <input
                                type="radio"
                                name="paymentMode"
                                value="Cash on Delivery"
                                checked>

                            <span>
                                Cash on Delivery
                            </span>

                        </label>

                        <!-- ONLINE PAYMENT -->

                        <label class="payment-option">

                            <input
                                type="radio"
                                name="paymentMode"
                                value="Online">

                            <span>
                                Pay Online (UPI / Cards / Net Banking)
                            </span>

                        </label>

                    </div>

                    <button
                        type="submit"
                        class="place-order-button"
                        id="placeOrderButton">

                        Place Order

                    </button>

                </form>

            </div>

            <!-- ORDER SUMMARY -->

            <div class="checkout-card">

                <h2>Order Summary</h2>

                <%
                    for (CartItem item : items) {

                        double itemTotal =
                                item.getPrice() * item.getQuantity();
                %>

                    <div class="order-item">

                        <%
                            if (item.getImagePath() != null
                                    && !item.getImagePath().isEmpty()) {
                        %>

                            <img
                                src="<%= item.getImagePath() %>"
                                class="item-image"
                                alt="<%= item.getItemName() %>">

                        <%
                            }
                        %>

                        <div class="item-details">

                            <div class="item-name">
                                <%= item.getItemName() %>
                            </div>

                            <div class="item-quantity">
                                Qty: <%= item.getQuantity() %>
                            </div>

                        </div>

                        <div class="item-price">

                            &#8377;<%= String.format("%.2f", itemTotal) %>

                        </div>

                    </div>

                <%
                    }
                %>

                <!-- TOTAL SECTION -->

                <div class="total-section">

                    <div class="total-row">

                        <span>Item Total</span>

                        <span>
                            &#8377;<%= String.format("%.2f", total) %>
                        </span>

                    </div>

                    <div class="total-row">

                        <span>Delivery Fee</span>

                        <span>&#8377;0.00</span>

                    </div>

                    <div class="total-row final">

                        <span>Total</span>

                        <span>
                            &#8377;<%= String.format("%.2f", total) %>
                        </span>

                    </div>

                </div>

            </div>

        </div>

    </div>

<!-- LOGIN REQUIRED POPUP -->

<div class="login-popup-overlay" id="loginPopup">

    <div class="login-popup">

        <button
            type="button"
            class="login-popup-close"
            id="closeLoginPopup">
            &times;
        </button>

        <div class="login-popup-icon">
            &#128722;
        </div>

        <h2>You're Almost There!</h2>

        <h3>Just One Step Ahead</h3>

        <p>
            Please log in or create an account
            to place your order and enjoy delicious
            food with Virundhu!
        </p>

        <!-- LOGIN BUTTON -->

        <a
            href="<%= request.getContextPath() %>/login.jsp"
            class="login-popup-btn login-popup-login">

            Login

        </a>

        <!-- SIGN UP BUTTON -->

        <a
            href="<%= request.getContextPath() %>/signup.jsp"
            class="login-popup-btn login-popup-signup">

            Create an Account

        </a>

        <span class="login-popup-note">
            Your delicious journey is just one step away!
        </span>

    </div>

</div>
    <!-- RAZORPAY PAYMENT JAVASCRIPT -->


<script>
document.addEventListener("DOMContentLoaded", function() {

    console.log("Virundhu checkout JavaScript loaded");

    const checkoutForm = document.getElementById("checkoutForm");
    const placeOrderButton = document.getElementById("placeOrderButton");
    const loginPopup = document.getElementById("loginPopup");
    const closeLoginPopup = document.getElementById("closeLoginPopup");

    // Check elements
    console.log("Checkout form:", checkoutForm);
    console.log("Place order button:", placeOrderButton);
    console.log("Login popup:", loginPopup);

    // Check login session
    const isLoggedIn = <%= session.getAttribute("loggedInUser") != null %>;

    console.log("User logged in:", isLoggedIn);

    // Stop if required elements are missing
    if (!checkoutForm || !placeOrderButton || !loginPopup || !closeLoginPopup) {
        console.error("Checkout HTML elements are missing!");
        return;
    }

    function showLoginPopup() {
        loginPopup.classList.add("active");
        console.log("Login popup displayed");
    }

    function hideLoginPopup() {
        loginPopup.classList.remove("active");
    }

    closeLoginPopup.addEventListener("click", hideLoginPopup);

    loginPopup.addEventListener("click", function(event) {
        if (event.target === loginPopup) {
            hideLoginPopup();
        }
    });

    document.addEventListener("keydown", function(event) {
        if (event.key === "Escape") {
            hideLoginPopup();
        }
    });

    // Guest check when clicking Place Order
    placeOrderButton.addEventListener("click", function(event) {
        if (!isLoggedIn) {
            event.preventDefault();
            showLoginPopup();
        }
    });

    // Form submission
    checkoutForm.addEventListener("submit", async function(event) {

        if (!isLoggedIn) {
            event.preventDefault();
            showLoginPopup();
            return;
        }

        const selectedPayment = document.querySelector(
            'input[name="paymentMode"]:checked'
        ).value;

        // COD
        if (selectedPayment === "Cash on Delivery") {
            return;
        }

        // Online payment
        event.preventDefault();

        const button = placeOrderButton;
        button.disabled = true;
        button.innerText = "Opening Payment...";

        let paymentFailureShown = false;

        function resetButton() {
            button.disabled = false;
            button.innerText = "Place Order";
        }

        try {

            const response = await fetch(
                "<%= request.getContextPath() %>/createRazorpayOrder",
                { method: "POST" }
            );

            const data = await response.json();

            if (!response.ok) {
                throw new Error(data.error || "Unable to create payment.");
            }

            const options = {
                key: data.keyId,
                amount: data.amount,
                currency: data.currency,
                name: "Virundhu",
                description: "Food Order",
                order_id: data.orderId,

                handler: async function(paymentResponse) {

                    button.disabled = true;
                    button.innerText = "Verifying Payment...";

                    try {

                        const formData = new URLSearchParams();

                        formData.append("address",
                            document.getElementById("address").value);

                        formData.append("razorpay_order_id",
                            paymentResponse.razorpay_order_id);

                        formData.append("razorpay_payment_id",
                            paymentResponse.razorpay_payment_id);

                        formData.append("razorpay_signature",
                            paymentResponse.razorpay_signature);

                        const verifyResponse = await fetch(
                            "<%= request.getContextPath() %>/verifyRazorpayPayment",
                            {
                                method: "POST",
                                headers: {
                                    "Content-Type":
                                    "application/x-www-form-urlencoded;charset=UTF-8"
                                },
                                body: formData.toString()
                            }
                        );

                        const result = await verifyResponse.json();

                        if (verifyResponse.ok && result.success === true) {

                            window.location.href =
                                "<%= request.getContextPath() %>/orderSuccess";

                        } else {
                            throw new Error(
                                result.message || result.error ||
                                "Payment verification failed."
                            );
                        }

                    } catch (error) {
                        alert("Payment verification failed: " + error.message);
                        resetButton();
                    }
                },

                modal: {
                    ondismiss: function() {
                        resetButton();

                        if (!paymentFailureShown) {
                            alert("Payment cancelled. You can try again.");
                        }
                    }
                },

                theme: {
                    color: "#ff6b00"
                }
            };

            const razorpay = new Razorpay(options);

            razorpay.on("payment.failed", function(paymentError) {

                paymentFailureShown = true;

                alert(
                    "Payment Failed: " +
                    (paymentError.error.description ||
                    "Your payment could not be completed.")
                );

                resetButton();
            });

            razorpay.open();

        } catch (error) {
            alert("Payment Error: " + error.message);
            resetButton();
        }

    });

});
</script>


</body>
</html>
