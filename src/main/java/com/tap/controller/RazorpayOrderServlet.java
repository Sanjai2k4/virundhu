
package com.tap.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.UUID;

import org.json.JSONObject;

import com.razorpay.RazorpayClient;
import com.razorpay.Order;

import com.tap.model.Cart;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/createRazorpayOrder")
public class RazorpayOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {

            // 1. Get existing session
            HttpSession session = request.getSession(false);

            if (session == null) {
                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);

                JSONObject error = new JSONObject();
                error.put("error", "Session expired. Please login.");

                response.getWriter().write(error.toString());
                return;
            }

            // 2. Check logged-in user
            Object userObject = session.getAttribute("loggedInUser");

            if (!(userObject instanceof User)) {

                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);

                JSONObject error = new JSONObject();
                error.put("error", "Please login to continue.");

                response.getWriter().write(error.toString());
                return;
            }

            User loggedInUser = (User) userObject;

            if (loggedInUser.getUserId() <= 0) {

                response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);

                JSONObject error = new JSONObject();
                error.put("error", "Invalid user session. Please login again.");

                response.getWriter().write(error.toString());
                return;
            }

            // 3. Get cart from session
            Object cartObject = session.getAttribute("cart");

            if (!(cartObject instanceof Cart)) {

                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);

                JSONObject error = new JSONObject();
                error.put("error", "Cart is empty.");

                response.getWriter().write(error.toString());
                return;
            }

            Cart cart = (Cart) cartObject;

            if (cart.getItems() == null || cart.getItems().isEmpty()) {

                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);

                JSONObject error = new JSONObject();
                error.put("error", "Cart is empty.");

                response.getWriter().write(error.toString());
                return;
            }

            // 4. Read Razorpay credentials
            String keyId = System.getenv("RAZORPAY_KEY_ID");

            String keySecret = System.getenv("RAZORPAY_KEY_SECRET");

            if (keyId == null || keyId.isBlank()
                    || keySecret == null || keySecret.isBlank()) {

                throw new IllegalStateException(
                    "Razorpay credentials are missing"
                );
            }

            // 5. Calculate amount from server-side cart
            BigDecimal amountInPaise =
                    BigDecimal.valueOf(cart.getTotal())
                    .multiply(BigDecimal.valueOf(100))
                    .setScale(0, RoundingMode.HALF_UP);

            long amount = amountInPaise.longValueExact();

            if (amount <= 0) {

                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);

                JSONObject error = new JSONObject();
                error.put("error", "Invalid payment amount.");

                response.getWriter().write(error.toString());
                return;
            }

            // 6. Connect to Razorpay
            RazorpayClient razorpay =
                    new RazorpayClient(keyId, keySecret);

            // 7. Create Razorpay order request
            JSONObject orderRequest = new JSONObject();

            orderRequest.put("amount", amount);
            orderRequest.put("currency", "INR");

            orderRequest.put(
                "receipt",
                "v_" + UUID.randomUUID()
                    .toString()
                    .replace("-", "")
                    .substring(0, 20)
            );

            // 8. Create Razorpay order
            Order razorpayOrder =
                    razorpay.orders.create(orderRequest);

            String razorpayOrderId =
                    razorpayOrder.get("id");

            // 9. Store order details in session
            session.setAttribute(
                "razorpayOrderId",
                razorpayOrderId
            );

            session.setAttribute(
                "razorpayAmount",
                amount
            );

            // Store authenticated user's ID for later verification
            session.setAttribute(
                "razorpayUserId",
                loggedInUser.getUserId()
            );

            // 10. Send order details to frontend
            JSONObject result = new JSONObject();

            result.put("orderId", razorpayOrderId);
            result.put("amount", amount);
            result.put("currency", "INR");
            result.put("keyId", keyId);

            response.setStatus(HttpServletResponse.SC_OK);
            response.getWriter().write(result.toString());

            System.out.println(
                "Razorpay order created successfully: " + razorpayOrderId
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);

            JSONObject error = new JSONObject();

            error.put(
                "error",
                "Unable to create Razorpay order"
            );

            response.getWriter().write(error.toString());
        }
    }
}
