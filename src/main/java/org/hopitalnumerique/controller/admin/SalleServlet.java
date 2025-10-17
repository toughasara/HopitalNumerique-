package org.hopitalnumerique.controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hopitalnumerique.model.Salle;
import org.hopitalnumerique.service.SalleService;
import org.hopitalnumerique.service.imp.SalleServiceImp;

import java.io.IOException;
import java.util.List;
import java.util.Optional;

@WebServlet("/admin/salles/*")
public class SalleServlet extends HttpServlet {

    private SalleService salleService = new SalleServiceImp();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();

        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                List<Salle> salles = salleService.findAllSallesActives();
                req.setAttribute("salles", salles);
                req.getRequestDispatcher("/WEB-INF/views/admin/salles.jsp").forward(req, resp);
            }
            else if (pathInfo.equals("/add")) {
                req.getRequestDispatcher("/WEB-INF/views/admin/salle-form.jsp").forward(req, resp);
            }
            else if (pathInfo.equals("/edit")) {
                String idParam = req.getParameter("id");
                if (idParam != null && !idParam.isEmpty()) {
                    Long salleId = Long.parseLong(idParam);
                    Optional<Salle> salle = salleService.findById(salleId);
                    salle.ifPresent(s -> req.setAttribute("salle", s));
                }
                req.getRequestDispatcher("/WEB-INF/views/admin/salle-form.jsp").forward(req, resp);
            }
            else if (pathInfo.equals("/desactiver")) {
                String idParam = req.getParameter("id");
                if (idParam != null && !idParam.isEmpty()) {
                    Long salleId = Long.parseLong(idParam);
                    salleService.desactiverSalle(salleId);
                    resp.sendRedirect(req.getContextPath() + "/admin/salles?success=Salle désactivée avec succès");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/admin/salles?error=ID de salle manquant");
                }
            }
            else if (pathInfo.equals("/disponibilite")) {
                String idParam = req.getParameter("id");
                if (idParam != null && !idParam.isEmpty()) {
                    Long salleId = Long.parseLong(idParam);
                    Optional<Salle> salle = salleService.findById(salleId);
                    salle.ifPresent(s -> req.setAttribute("salle", s));
                }
                req.getRequestDispatcher("/WEB-INF/views/admin/salle-disponibilite.jsp").forward(req, resp);
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/salles?error=" + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String nomSalle = req.getParameter("nomSalle");
            String capaciteParam = req.getParameter("capacite");
            String idParam = req.getParameter("id");

            if (nomSalle == null || nomSalle.trim().isEmpty() || capaciteParam == null) {
                resp.sendRedirect(req.getContextPath() + "/admin/salles?error=Tous les champs sont obligatoires");
                return;
            }

            int capacite = Integer.parseInt(capaciteParam);
            Salle salle;

            if (idParam != null && !idParam.trim().isEmpty()) {
                Long salleId = Long.parseLong(idParam);
                salle = salleService.findById(salleId)
                        .orElseThrow(() -> new Exception("Salle non trouvée"));
                salle.setNomSalle(nomSalle.trim());
                salle.setCapacite(capacite);
            } else {
                salle = new Salle(nomSalle.trim(), capacite);
            }

            salleService.save(salle);
            resp.sendRedirect(req.getContextPath() + "/admin/salles?success=Salle enregistrée avec succès");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/salles?error=" + e.getMessage());
        }
    }
}