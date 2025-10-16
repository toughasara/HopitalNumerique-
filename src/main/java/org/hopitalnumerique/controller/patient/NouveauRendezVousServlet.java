package org.hopitalnumerique.controller.patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hopitalnumerique.model.Patient;
import org.hopitalnumerique.service.ConsultationService;
import org.hopitalnumerique.service.DocteurService;
import org.hopitalnumerique.service.imp.ConsultationServiceImp;
import org.hopitalnumerique.service.imp.DocteurServiceImp;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Map;

@WebServlet("/patient/rendezvous/nouveau")
public class NouveauRendezVousServlet extends HttpServlet {

    private ConsultationService consultationService = new ConsultationServiceImp();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String docteurIdParam = request.getParameter("docteurId");

            if(docteurIdParam == null || docteurIdParam.trim().isEmpty()){
                response.sendRedirect(request.getContextPath() + "/patient/docteurs");
                return;
            }

            Long docteurId = Long.parseLong(docteurIdParam);

            String dateParm = request.getParameter("date");
            LocalDate date = (dateParm != null && !dateParm.trim().isEmpty())
                    ? LocalDate.parse(dateParm)
                    : LocalDate.now();

            Map<String, Object> calendrierData = consultationService.getCreneauxDisponiblesDocteur(docteurId, date);

            request.setAttribute("calendrierData", calendrierData);
            request.setAttribute("docteurId", docteurId);

            request.getRequestDispatcher("/WEB-INF/views/patient/nouveau-rendezvous.jsp")
                    .forward(request, response);
        }catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/patient/nouveau-rendezvous.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String docteurIdParam = req.getParameter("docteurId");
            String dateParam = req.getParameter("dateSelected");
            String creneauParam = req.getParameter("creneauSelected");
            String motif = req.getParameter("motif");

            if (docteurIdParam == null || dateParam == null || creneauParam == null || motif == null || motif.trim().isEmpty()) {
                req.setAttribute("error", "Tous les champs sont obligatoires");
                resp.sendRedirect(req.getContextPath() + "/patient/rendezvous/nouveau?docteurId=" + docteurIdParam);
                return;
            }

            Patient patient = (Patient) req.getSession().getAttribute("user");
            if (patient == null) {
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }

            Long docteurId = Long.parseLong(docteurIdParam);
            LocalDate date = LocalDate.parse(dateParam);
            LocalTime creneau = LocalTime.parse(creneauParam);


            consultationService.creerConsultation(docteurId, patient.getId(), date, creneau, motif.trim());

            resp.sendRedirect(req.getContextPath() + "/patient/consultations?success=true");

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors de la réservation : " + e.getMessage());

            String docteurId = req.getParameter("docteurId");
            req.getRequestDispatcher("/WEB-INF/views/patient/nouveau-rendezvous.jsp?docteurId=" + docteurId).forward(req, resp);
        }
    }
}
