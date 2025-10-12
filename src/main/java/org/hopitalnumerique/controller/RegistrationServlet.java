package org.hopitalnumerique.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hopitalnumerique.config.DatabaseConfig;
import org.hopitalnumerique.config.SecurityConfig;
import org.hopitalnumerique.dto.PatientRegistrationDTO;
import org.hopitalnumerique.service.PatientService;
import org.hopitalnumerique.service.imp.PatientServiceImpl;

import java.io.IOException;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {

    private PatientService patientService = new PatientServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PatientRegistrationDTO registrationDTO = new PatientRegistrationDTO();
        registrationDTO.setNom(request.getParameter("nom"));
        registrationDTO.setPrenom(request.getParameter("prenom"));
        registrationDTO.setEmail(request.getParameter("email"));
        registrationDTO.setMotDePasse(request.getParameter("motDePasse"));
        registrationDTO.setPoids(Double.parseDouble(request.getParameter("poids")));
        registrationDTO.setTaille(Double.parseDouble(request.getParameter("taille")));

        try {
            patientService.registerPatient(registrationDTO);
            response.sendRedirect(request.getContextPath() + SecurityConfig.LOGIN_URL);
        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            request.setAttribute("patient", registrationDTO);
            request.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(request, response);
        }
    }
}