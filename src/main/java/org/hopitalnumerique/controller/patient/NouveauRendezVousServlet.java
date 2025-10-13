package org.hopitalnumerique.controller.patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hopitalnumerique.service.ConsultationService;
import org.hopitalnumerique.service.DocteurService;
import org.hopitalnumerique.service.imp.ConsultationServiceImp;
import org.hopitalnumerique.service.imp.DocteurServiceImp;

import java.io.IOException;
import java.time.LocalDate;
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
            request.getRequestDispatcher("/WEB-INF/views/patient/nouveau-rendezvous.jsp")
                    .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        super.doPost(req, resp);
    }
}
