
package com.tap.controller;

import java.io.IOException;
import java.security.SecureRandom;
import java.util.Base64;

import com.tap.util.GoogleOAuthUtil;
import com.google.api.client.googleapis.auth.oauth2.GoogleAuthorizationCodeRequestUrl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/google-login")
public class GoogleLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final SecureRandom SECURE_RANDOM =
            new SecureRandom();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Generate secure OAuth state
            byte[] stateBytes = new byte[32];
            SECURE_RANDOM.nextBytes(stateBytes);

            String state = Base64.getUrlEncoder()
                    .withoutPadding()
                    .encodeToString(stateBytes);

            request.getSession().setAttribute(
                    "googleOAuthState", state);

            // Build Google authorization URL
            GoogleAuthorizationCodeRequestUrl authorizationUrl =
                    GoogleOAuthUtil.getFlow()
                            .newAuthorizationUrl()
                            .setRedirectUri(
                                    GoogleOAuthUtil.getRedirectUri())
                            .setState(state)
                            .set("prompt", "select_account");

            response.sendRedirect(authorizationUrl.build());

        } catch (Exception e) {

            e.printStackTrace();

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to start Google Sign-In."
            );
        }
    }
}
