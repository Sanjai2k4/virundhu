
package com.tap.controller;

import java.io.IOException;
import java.security.MessageDigest;
import java.util.Collections;

import com.google.api.client.googleapis.auth.oauth2.GoogleAuthorizationCodeTokenRequest;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdTokenVerifier;
import com.google.api.client.googleapis.auth.oauth2.GoogleTokenResponse;
import com.google.api.client.googleapis.javanet.GoogleNetHttpTransport;
import com.google.api.client.http.javanet.NetHttpTransport;
import com.google.api.client.json.gson.GsonFactory;

import com.tap.daoimpl.UserDaoImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/google-callback")
public class GoogleCallbackServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDaoImpl userDao = new UserDaoImpl();

    private static final String REDIRECT_URI =
            "http://localhost:8080/virundhu/google-callback";

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String contextPath = request.getContextPath();

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(
                    contextPath + "/login.jsp?error=google");
            return;
        }

        // Validate OAuth state
        String expectedState =
                (String) session.getAttribute("googleOAuthState");

        String receivedState = request.getParameter("state");

        session.removeAttribute("googleOAuthState");

        if (expectedState == null || receivedState == null
                || !MessageDigest.isEqual(
                        expectedState.getBytes(
                                java.nio.charset.StandardCharsets.UTF_8),
                        receivedState.getBytes(
                                java.nio.charset.StandardCharsets.UTF_8))) {

            response.sendRedirect(
                    contextPath + "/login.jsp?error=google");
            return;
        }

        if (request.getParameter("error") != null) {
            response.sendRedirect(contextPath + "/login.jsp");
            return;
        }

        String code = request.getParameter("code");

        if (code == null || code.isBlank()) {
            response.sendRedirect(
                    contextPath + "/login.jsp?error=google");
            return;
        }

        try {
            String clientId =
                    System.getenv("VIRUNDHU_GOOGLE_CLIENT_ID");

            String clientSecret =
                    System.getenv("VIRUNDHU_GOOGLE_CLIENT_SECRET");

            if (clientId == null || clientId.isBlank()
                    || clientSecret == null || clientSecret.isBlank()) {

                throw new IllegalStateException(
                        "Google OAuth credentials are missing.");
            }

            // Exchange authorization code for Google tokens
            NetHttpTransport transport =
                    GoogleNetHttpTransport.newTrustedTransport();

            GsonFactory jsonFactory =
                    GsonFactory.getDefaultInstance();

            GoogleTokenResponse tokenResponse =
                    new GoogleAuthorizationCodeTokenRequest(
                            transport,
                            jsonFactory,
                            clientId,
                            clientSecret,
                            code,
                            REDIRECT_URI
                    ).execute();

            // Verify Google ID token
            GoogleIdTokenVerifier verifier =
                    new GoogleIdTokenVerifier.Builder(
                            transport,
                            jsonFactory
                    )
                    .setAudience(Collections.singletonList(clientId))
                    .build();

            GoogleIdToken idToken =
                    verifier.verify(tokenResponse.getIdToken());

            if (idToken == null) {
                throw new SecurityException(
                        "Google ID token verification failed.");
            }

            GoogleIdToken.Payload payload =
                    idToken.getPayload();

            String email = payload.getEmail();

            if (email == null || email.isBlank()
                    || !Boolean.TRUE.equals(
                            payload.getEmailVerified())) {

                throw new SecurityException(
                        "Google email is not verified.");
            }

            email = email.trim().toLowerCase();

            // Search for an existing Virundhu account
            User user = userDao.getUserByEmail(email);

            // Gmail not registered: redirect to registration
            if (user == null) {
                response.sendRedirect(
                        contextPath + "/signup.jsp?error=google_account_not_found");
                return;
            }

            // Gmail found: log in
            request.changeSessionId();

            session = request.getSession();

            session.setAttribute("loggedInUser", user);

            response.sendRedirect(contextPath + "/");

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    contextPath + "/login.jsp?error=google");
        }
    }
}
