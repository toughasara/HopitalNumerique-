package org.hopitalnumerique.config;

import org.hopitalnumerique.model.enums.Role;

public class SecurityConfig {

    public static final String[] PUBLIC_URLS = {
            "/",
            "/login",
            "/register",
            "/logout"
    };

    public static final String[] PATIENT_URLS = {
            "/patient/**"
    };

    public static final String[] DOCTEUR_URLS = {
            "/docteur/**"
    };

    public static final String[] ADMIN_URLS = {
            "/admin/**"
    };

    public static boolean isPublicUrl(String path) {
        for (String publicUrl : PUBLIC_URLS) {
            if (publicUrl.endsWith("/**")) {
                String baseUrl = publicUrl.replace("/**", "");
                if (path.startsWith(baseUrl)) {
                    return true;
                }
            } else if (path.equals(publicUrl)) {
                return true;
            }
        }
        return false;
    }

    public static boolean hasAccess(Role userRole, String path) {

        String[] allowedUrls;
        switch (userRole) {
            case ADMIN:
                allowedUrls = ADMIN_URLS;
                break;
            case PATIENT:
                allowedUrls = PATIENT_URLS;
                break;
            case DOCTEUR:
                allowedUrls = DOCTEUR_URLS;
                break;
            default:
                return false;
        }

        for (String allowedUrl : allowedUrls) {
            if (allowedUrl.endsWith("/**")) {
                String baseUrl = allowedUrl.replace("/**", "");
                if (path.startsWith(baseUrl)) {
                    return true;
                }
            } else if (path.equals(allowedUrl)) {
                return true;
            }
        }

        return false;
    }

    public static String getDefaultSuccessUrl(Role role) {
        switch (role) {
            case ADMIN:
                return "/admin/dashboard";
            case DOCTEUR:
                return "/docteur/dashboard";
            case PATIENT:
                return "/patient/dashboard";
            default:
                return "/dashboard";
        }
    }
}