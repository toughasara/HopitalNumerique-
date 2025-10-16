package org.hopitalnumerique.controller.patient;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hopitalnumerique.model.Consultation;
import org.hopitalnumerique.model.Patient;
import org.hopitalnumerique.service.ConsultationService;
import org.hopitalnumerique.service.imp.ConsultationServiceImp;

import java.io.IOException;
import java.util.List;

@WebServlet("/patient/consultations")
public class ConsultationServlet extends HttpServlet {

    private ConsultationService consultationService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        this.consultationService = new ConsultationServiceImp();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Patient patient = (Patient) req.getSession().getAttribute("user");
            if (patient == null) {
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }

            List<Consultation> consultations = consultationService.findAllByPatient(patient.getId());

            String success = req.getParameter("success");
            if (success != null && success.equals("true")) {
                req.setAttribute("successMessage", "Votre rendez-vous a été réservé avec succès !");
            }

            req.setAttribute("consultations", consultations);
            req.getRequestDispatcher("/WEB-INF/views/patient/consultations.jsp")
                    .forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors du chargement des consultations : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/patient/consultations.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Patient patient = (Patient) req.getSession().getAttribute("user");
            if (patient == null) {
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }

            String consultationIdParam = req.getParameter("consultationId");
            if (consultationIdParam == null || consultationIdParam.trim().isEmpty()) {
                resp.sendRedirect(req.getContextPath() + "/patient/consultations?error=Consultation non spécifiée");
                return;
            }

            Long consultationId = Long.parseLong(consultationIdParam);

            consultationService.annulerConsultation(consultationId, patient.getId());

            resp.sendRedirect(req.getContextPath() + "/patient/consultations?success=Consultation annulée avec succès");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/patient/consultations?error=" + e.getMessage());
        }
    }
}