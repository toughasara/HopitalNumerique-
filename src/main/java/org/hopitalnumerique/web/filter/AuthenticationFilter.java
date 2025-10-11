package org.hopitalnumerique.web.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.hopitalnumerique.config.SecurityConfig;
import org.hopitalnumerique.exceptions.AuthenticationException;
import org.hopitalnumerique.exceptions.AuthorizationException;
import org.hopitalnumerique.model.Personne;

import java.io.IOException;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        try {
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
                throw new AuthenticationException("Utilisateur non authentifié");
            }

            if (!SecurityConfig.hasAccess(user.getRole(), path)) {
                throw new AuthorizationException("Acces refuse pour le role: " + user.getRole());
            }

            httpRequest.setAttribute("currentUser", user);
            chain.doFilter(request, response);

        } catch (AuthenticationException e) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + SecurityConfig.LOGIN_URL);
        } catch (AuthorizationException e) {
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            httpResponse.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Erreur interne");
        }
    }
}