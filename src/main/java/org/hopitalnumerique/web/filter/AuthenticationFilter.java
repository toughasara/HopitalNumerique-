package org.hopitalnumerique.web.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.hopitalnumerique.config.SecurityConfig;
import org.hopitalnumerique.model.Personne;

import java.io.IOException;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        String requestURI = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        String path = requestURI.substring(contextPath.length());

        if (SecurityConfig.isPublicUrl(path)) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = httpRequest.getSession(false);

        Personne user = (session != null) ? (Personne) session.getAttribute("user") : null;

        if (user == null) {
            httpResponse.sendRedirect(contextPath + SecurityConfig.LOGIN_URL);
            return;
        }

        if (!SecurityConfig.hasAccess(user.getRole(), path)) {
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Accès non autorisé");
            return;
        }

        httpRequest.setAttribute("currentUser", user);

        chain.doFilter(request, response);
    }
}