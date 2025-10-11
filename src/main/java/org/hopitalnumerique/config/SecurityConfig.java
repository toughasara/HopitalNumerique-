package org.hopitalnumerique.config;

import org.hopitalnumerique.model.enums.Role;

public class SecurityConfig {

    public static final String[] PUBLIC_URLS = {
            "/",
            "/home",
            "/login",
            "/register",
            "/logout",
            "/css/**",
            "/js/**",
            "/images/**",
            "/error/**"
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

    public static final String LOGIN_URL = "/login";
    public static final String LOGIN_ERROR_URL = "/login?error=true";
    public static final String ACCESS_DENIED_URL = "/error/403";
    public static final String INTERNAL_ERROR_URL = "/error/500";

    public static boolean isPublicUrl(String path) {
        if (path == null || path.trim().isEmpty()) {
            return false;
        }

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
        if (userRole == null || path == null) {
            return false;
        }

        if (userRole == Role.ADMIN) {
            return true;
        }

        String[] allowedUrls;
        switch (userRole) {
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
        if (role == null) {
            return "/";
        }

        switch (role) {
            case ADMIN:
                return "/admin/dashboard";
            case DOCTEUR:
                return "/docteur/dashboard";
            case PATIENT:
                return "/patient/dashboard";
            default:
                return "/";
        }
    }
}