package org.hopitalnumerique.controller.patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hopitalnumerique.model.Departement;
import org.hopitalnumerique.model.Docteur;
import org.hopitalnumerique.service.DocteurService;
import org.hopitalnumerique.service.imp.DocteurServiceImp;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/patient/docteurs")
public class DocteurListServlet extends HttpServlet {

    private DocteurService docteurService = new DocteurServiceImp();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Map<Departement, List<Docteur>> docteurs = docteurService.getDocteursGroupesParDepartement();
            request.setAttribute("docteurs", docteurs);

            int totalDocteurs = docteurs.values().stream()
                    .mapToInt(List::size)
                    .sum();

            request.setAttribute("totalDocteurs", totalDocteurs);

            request.getRequestDispatcher("/WEB-INF/views/patient/docteurs.jsp").forward(request, response);
        }catch (Exception e){
            request.setAttribute("error", "erreur lors du chargement des docteurs: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/patient/docteurs.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        super.doPost(req, resp);
    }
}
