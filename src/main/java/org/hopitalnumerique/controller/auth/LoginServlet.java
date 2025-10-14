package org.hopitalnumerique.controller.auth;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.hopitalnumerique.dto.LoginRequestDTO;
import org.hopitalnumerique.model.Personne;
import org.hopitalnumerique.service.AuthService;
import org.hopitalnumerique.service.imp.AuthServiceImp;

import java.io.IOException;
import java.util.Optional;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private AuthService authService = new AuthServiceImp();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            Personne user = (Personne) session.getAttribute("user");
            String dashboardUrl = authService.getDashboardUrl(user);
            response.sendRedirect(request.getContextPath() + dashboardUrl);
            return;
        }

        request.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        LoginRequestDTO loginRequest = new LoginRequestDTO(email, password);

        try {
            Optional<Personne> userOptional = authService.authenticate(loginRequest);

            if (userOptional.isPresent()) {
                Personne user = userOptional.get();

                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("userRole", user.getRole());

                String dashboardUrl = authService.getDashboardUrl(user);
                response.sendRedirect(request.getContextPath() + dashboardUrl);

            } else {
                request.setAttribute("error", "Email ou mot de passe incorrect");
                request.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("error", "Erreur d'authentification: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(request, response);
        }
    }
}