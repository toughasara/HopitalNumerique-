package org.hopitalnumerique.controller.patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hopitalnumerique.config.SecurityConfig;
import org.hopitalnumerique.dto.PatientRegistrationDTO;
import org.hopitalnumerique.model.Patient;
import org.hopitalnumerique.service.PatientService;
import org.hopitalnumerique.service.imp.PatientServiceImpl;

import java.io.IOException;

@WebServlet("/patient/profile")
public class PatientProfileServlet extends HttpServlet {

    private PatientService patientService = new PatientServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/WEB-INF/views/patient/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Patient patientSession = (Patient) request.getSession().getAttribute("user");
            if (patientSession == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            PatientRegistrationDTO updateDTO = new PatientRegistrationDTO();
            updateDTO.setNom(request.getParameter("nom"));
            updateDTO.setPrenom(request.getParameter("prenom"));
            updateDTO.setEmail(request.getParameter("email"));
            updateDTO.setMotDePasse(request.getParameter("motDePasse"));
            updateDTO.setPoids(Double.parseDouble(request.getParameter("poids")));
            updateDTO.setTaille(Double.parseDouble(request.getParameter("taille")));

            Patient updatedPatient = patientService.updatePatient(patientSession.getId(), updateDTO);
            request.getSession().setAttribute("user", updatedPatient);
            response.sendRedirect(request.getContextPath() + "/patient/profile?success=true");
        }catch (Exception e){
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/patient/profile.jsp").forward(request, response);
        }
    }
}