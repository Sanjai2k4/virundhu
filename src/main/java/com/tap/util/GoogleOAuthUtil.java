
package com.tap.util;

import java.io.IOException;
import java.security.GeneralSecurityException;
import java.util.List;

import com.google.api.client.googleapis.auth.oauth2.GoogleAuthorizationCodeFlow;
import com.google.api.client.googleapis.auth.oauth2.GoogleClientSecrets;
import com.google.api.client.googleapis.javanet.GoogleNetHttpTransport;
import com.google.api.client.json.gson.GsonFactory;
import com.google.api.client.http.javanet.NetHttpTransport;

public class GoogleOAuthUtil {

    private static final String CLIENT_ID =
            System.getenv("VIRUNDHU_GOOGLE_CLIENT_ID");

    private static final String CLIENT_SECRET =
            System.getenv("VIRUNDHU_GOOGLE_CLIENT_SECRET");

    private static final String REDIRECT_URI =
            "http://localhost:8080/virundhu/google-callback";

    private static final List<String> SCOPES =
            List.of("openid", "email", "profile");

    public static GoogleAuthorizationCodeFlow getFlow()
            throws IOException, GeneralSecurityException {

        if (CLIENT_ID == null || CLIENT_ID.isBlank()
                || CLIENT_SECRET == null || CLIENT_SECRET.isBlank()) {
            throw new IllegalStateException(
                    "Google OAuth environment variables are missing.");
        }

        NetHttpTransport transport =
                GoogleNetHttpTransport.newTrustedTransport();

        GsonFactory jsonFactory = GsonFactory.getDefaultInstance();

        GoogleClientSecrets.Details details =
                new GoogleClientSecrets.Details();

        details.setClientId(CLIENT_ID);
        details.setClientSecret(CLIENT_SECRET);

        GoogleClientSecrets clientSecrets =
                new GoogleClientSecrets().setWeb(details);

        return new GoogleAuthorizationCodeFlow.Builder(
                transport,
                jsonFactory,
                clientSecrets,
                SCOPES
        ).setAccessType("online").build();
    }

    public static String getRedirectUri() {
        return REDIRECT_URI;
    }
}
