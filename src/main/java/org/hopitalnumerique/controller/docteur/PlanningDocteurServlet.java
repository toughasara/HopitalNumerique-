package org.hopitalnumerique.controller.docteur;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hopitalnumerique.model.Consultation;
import org.hopitalnumerique.model.Docteur;
import org.hopitalnumerique.service.ConsultationService;
import org.hopitalnumerique.service.imp.ConsultationServiceImp;

import java.io.IOException;
import java.util.List;

@WebServlet("/docteur/planning")
public class PlanningDocteurServlet extends HttpServlet {

    private ConsultationService consultationService = new ConsultationServiceImp();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Docteur docteur = (Docteur) req.getSession().getAttribute("user");
            if (docteur == null) {
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }

            List<Consultation> consultations = consultationService.findConsultationsByDocteur(docteur.getId());
            req.setAttribute("consultations", consultations);

            req.getRequestDispatcher("/WEB-INF/views/docteur/planning.jsp")
                    .forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur lors du chargement du planning : " + e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/docteur/planning.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Docteur docteur = (Docteur) req.getSession().getAttribute("user");
            if (docteur == null) {
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }

            String action = req.getParameter("action");
            String consultationIdParam = req.getParameter("consultationId");

            if (consultationIdParam == null || consultationIdParam.trim().isEmpty()) {
                resp.sendRedirect(req.getContextPath() + "/docteur/planning?error=Consultation non spécifiée");
                return;
            }

            Long consultationId = Long.parseLong(consultationIdParam);

            switch (action) {
                case "accepter":
                    consultationService.accepterConsultation(consultationId, docteur.getId());
                    resp.sendRedirect(req.getContextPath() + "/docteur/planning?success=Consultation acceptée");
                    break;

                case "refuser":
                    consultationService.refuserConsultation(consultationId, docteur.getId());
                    resp.sendRedirect(req.getContextPath() + "/docteur/planning?success=Consultation refusée");
                    break;

                case "terminer":
                    String compteRendu = req.getParameter("compteRendu");
                    if (compteRendu == null || compteRendu.trim().isEmpty()) {
                        resp.sendRedirect(req.getContextPath() + "/docteur/planning?error=Le compte rendu est obligatoire");
                        return;
                    }
                    consultationService.terminerConsultation(consultationId, docteur.getId(), compteRendu.trim());
                    resp.sendRedirect(req.getContextPath() + "/docteur/planning?success=Consultation terminée");
                    break;

                default:
                    resp.sendRedirect(req.getContextPath() + "/docteur/planning?error=Action non reconnue");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/docteur/planning?error=" + e.getMessage());
        }
    }
}