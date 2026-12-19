
package com.tap.util;

import java.io.IOException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/razorpayConfigCheck")
public class RazorpayConfigCheckServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        String keyId =
                System.getenv("RAZORPAY_KEY_ID");

        String keySecret =
                System.getenv("RAZORPAY_KEY_SECRET");

        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        if (keyId != null && !keyId.isEmpty()
                && keySecret != null && !keySecret.isEmpty()) {

            response.getWriter().println(
                    "Razorpay credentials loaded successfully!");

        } else {

            response.getWriter().println(
                    "Razorpay credentials are missing!");
        }
    }
}
