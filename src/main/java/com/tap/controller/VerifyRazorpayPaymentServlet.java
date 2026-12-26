
package com.tap.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.HexFormat;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

import org.json.JSONObject;

import com.razorpay.RazorpayClient;
import com.razorpay.Payment;

import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.User;
import com.tap.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/verifyRazorpayPayment")
public class VerifyRazorpayPaymentServlet extends HttpServlet {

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
                sendError(response, 401, "Session expired. Please login.");
                return;
            }

            // 2. Authenticate logged-in user
            Object userObject = session.getAttribute("loggedInUser");

            if (!(userObject instanceof User)) {
                sendError(response, 401, "Please login to continue.");
                return;
            }

            User loggedInUser = (User) userObject;

            int userId = loggedInUser.getUserId();

            if (userId <= 0) {
                sendError(response, 401, "Invalid user session.");
                return;
            }

            // 3. Verify that this Razorpay order belongs to this user
            Object savedUserObject =
                    session.getAttribute("razorpayUserId");

            if (!(savedUserObject instanceof Number)
                    || ((Number) savedUserObject).intValue() != userId) {

                sendError(response, 403,
                        "Payment session does not belong to this user.");
                return;
            }

            // 4. Get payment details from request
            String razorpayOrderId =
                    request.getParameter("razorpay_order_id");

            String razorpayPaymentId =
                    request.getParameter("razorpay_payment_id");

            String razorpaySignature =
                    request.getParameter("razorpay_signature");

            String address = request.getParameter("address");

            if (isBlank(razorpayOrderId)
                    || isBlank(razorpayPaymentId)
                    || isBlank(razorpaySignature)
                    || isBlank(address)) {

                sendError(response, 400,
                        "Required payment details are missing.");
                return;
            }

            address = address.trim();

            // 5. Get saved payment details from session
            Object savedOrderObject =
                    session.getAttribute("razorpayOrderId");

            Object savedAmountObject =
                    session.getAttribute("razorpayAmount");

            if (!(savedOrderObject instanceof String)
                    || !(savedAmountObject instanceof Number)) {

                sendError(response, 400,
                        "Invalid payment session. Please try again.");
                return;
            }

            String savedOrderId = (String) savedOrderObject;

            long savedAmount =
                    ((Number) savedAmountObject).longValue();

            // 6. Match Razorpay order ID
            if (!savedOrderId.equals(razorpayOrderId)) {

                sendError(response, 400,
                        "Razorpay order ID mismatch.");
                return;
            }

            // 7. Get cart
            Object cartObject = session.getAttribute("cart");

            if (!(cartObject instanceof Cart)) {
                sendError(response, 400, "Cart is empty.");
                return;
            }

            Cart cart = (Cart) cartObject;

            if (cart.getItems() == null || cart.getItems().isEmpty()) {
                sendError(response, 400, "Cart is empty.");
                return;
            }

            // 8. Read Razorpay secret
            String keyId = System.getenv("RAZORPAY_KEY_ID");
            String keySecret = System.getenv("RAZORPAY_KEY_SECRET");

            if (isBlank(keyId) || isBlank(keySecret)) {
                sendError(response, 500,
                        "Payment configuration error.");
                return;
            }

            // 9. Recalculate amount using server-side cart
            BigDecimal cartAmount = BigDecimal.valueOf(cart.getTotal());

            long currentAmount = cartAmount
                    .multiply(BigDecimal.valueOf(100))
                    .setScale(0, RoundingMode.HALF_UP)
                    .longValueExact();

            if (currentAmount != savedAmount) {
                sendError(response, 400,
                        "Cart amount has changed. Please try again.");
                return;
            }

            // 10. Verify Razorpay signature
            String message = razorpayOrderId + "|" + razorpayPaymentId;

            String expectedSignature =
                    generateSignature(message, keySecret);

            boolean signatureValid = MessageDigest.isEqual(
                    expectedSignature.getBytes(StandardCharsets.UTF_8),
                    razorpaySignature.getBytes(StandardCharsets.UTF_8)
            );

            if (!signatureValid) {
                sendError(response, 400,
                        "Payment signature verification failed.");
                return;
            }

            // 11. Verify payment directly with Razorpay
            RazorpayClient razorpay =
                    new RazorpayClient(keyId, keySecret);

            Payment payment =
                    razorpay.payments.fetch(razorpayPaymentId);

            String fetchedOrderId = payment.get("order_id");
            String paymentStatus = payment.get("status");
            String currency = payment.get("currency");

            Object paymentAmountObject = payment.get("amount");

            if (!(paymentAmountObject instanceof Number)) {
                sendError(response, 400,
                        "Invalid payment amount returned by Razorpay.");
                return;
            }

            long paymentAmount =
                    ((Number) paymentAmountObject).longValue();

            // Confirm payment belongs to expected Razorpay order
            if (!razorpayOrderId.equals(fetchedOrderId)) {
                sendError(response, 400,
                        "Payment does not belong to this Razorpay order.");
                return;
            }

            // Confirm exact payment amount
            if (paymentAmount != savedAmount) {
                sendError(response, 400,
                        "Payment amount does not match the order.");
                return;
            }

            // Confirm currency
            if (!"INR".equals(currency)) {
                sendError(response, 400,
                        "Invalid payment currency.");
                return;
            }

            // Only captured payments are accepted
            if (!"captured".equalsIgnoreCase(paymentStatus)) {
                sendError(response, 400,
                        "Payment has not been captured successfully.");
                return;
            }

            // 12. Save verified order in database
            int orderId = savePaidOrder(
                    cart,
                    address,
                    savedAmount,
                    userId,
                    razorpayOrderId,
                    razorpayPaymentId
            );

            // 13. Clear cart after successful database commit
            cart.clearCart();

            session.setAttribute("lastOrderId", orderId);

            // Remove used payment session details
            session.removeAttribute("razorpayOrderId");
            session.removeAttribute("razorpayAmount");
            session.removeAttribute("razorpayUserId");

            // 14. Send success response
            JSONObject result = new JSONObject();

            result.put("success", true);
            result.put("orderId", orderId);

            response.setStatus(HttpServletResponse.SC_OK);
            response.getWriter().write(result.toString());

            System.out.println(
                    "Verified Razorpay payment and saved order: " + orderId
            );

        } catch (Exception e) {

            e.printStackTrace();

            sendError(
                    response,
                    500,
                    "Unable to complete order after payment verification."
            );
        }
    }

    // Generate HMAC SHA256 signature
    private String generateSignature(
            String message,
            String secret) throws Exception {

        Mac mac = Mac.getInstance("HmacSHA256");

        SecretKeySpec keySpec = new SecretKeySpec(
                secret.getBytes(StandardCharsets.UTF_8),
                "HmacSHA256"
        );

        mac.init(keySpec);

        byte[] hash = mac.doFinal(
                message.getBytes(StandardCharsets.UTF_8)
        );

        return HexFormat.of().formatHex(hash);
    }

    // Save paid order and order items in one transaction
    private int savePaidOrder(
            Cart cart,
            String address,
            long amountInPaise,
            int userId,
            String razorpayOrderId,
            String razorpayPaymentId) throws SQLException {

        String insertOrder =
                "INSERT INTO orders "
              + "(userId, restaurantId, totalAmount, status, "
              + "paymentMode, address, paymentStatus, "
              + "razorpayOrderId, razorpayPaymentId) "
              + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        String insertOrderItem =
                "INSERT INTO orderitem "
              + "(orderId, menuId, quantity, price) "
              + "VALUES (?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection()) {

            if (connection == null) {
                throw new SQLException("Database connection failed.");
            }

            connection.setAutoCommit(false);

            try {

                int restaurantId =
                        cart.getItems().get(0).getRestaurantId();

                BigDecimal totalAmount =
                        BigDecimal.valueOf(amountInPaise)
                                .movePointLeft(2);

                int orderId;

                // Insert order
                try (PreparedStatement statement =
                        connection.prepareStatement(
                                insertOrder,
                                PreparedStatement.RETURN_GENERATED_KEYS)) {

                    statement.setInt(1, userId);
                    statement.setInt(2, restaurantId);
                    statement.setBigDecimal(3, totalAmount);
                    statement.setString(4, "PLACED");
                    statement.setString(5, "Online");
                    statement.setString(6, address);
                    statement.setString(7, "PAID");
                    statement.setString(8, razorpayOrderId);
                    statement.setString(9, razorpayPaymentId);

                    statement.executeUpdate();

                    try (ResultSet resultSet =
                            statement.getGeneratedKeys()) {

                        if (!resultSet.next()) {
                            throw new SQLException(
                                    "Order ID was not generated.");
                        }

                        orderId = resultSet.getInt(1);
                    }
                }

                // Insert order items
                try (PreparedStatement statement =
                        connection.prepareStatement(insertOrderItem)) {

                    for (CartItem item : cart.getItems()) {

                        statement.setInt(1, orderId);
                        statement.setInt(2, item.getMenuId());
                        statement.setInt(3, item.getQuantity());
                        statement.setDouble(4, item.getPrice());

                        statement.addBatch();
                    }

                    statement.executeBatch();
                }

                connection.commit();

                return orderId;

            } catch (SQLException e) {

                connection.rollback();
                throw e;

            } finally {

                connection.setAutoCommit(true);
            }
        }
    }

    // Check empty or null values
    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    // Send JSON error response
    private void sendError(
            HttpServletResponse response,
            int status,
            String message) throws IOException {

        response.setStatus(status);

        JSONObject error = new JSONObject();

        error.put("success", false);
        error.put("error", message);

        response.getWriter().write(error.toString());
    }
}
