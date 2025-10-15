package org.hopitalnumerique.controller.admin;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hopitalnumerique.dto.DepartementDTO;
import org.hopitalnumerique.dto.DocteurDTO;
import org.hopitalnumerique.service.DepartementService;
import org.hopitalnumerique.service.DocteurService;
import org.hopitalnumerique.service.imp.DepartementServiceImp;
import org.hopitalnumerique.service.imp.DocteurServiceImp;

import java.io.IOException;
import java.util.List;
import java.util.Optional;

@WebServlet("/admin/docteurs/*")
public class DocteurServlet extends HttpServlet {

    private DocteurService docteurService;
    private DepartementService departementService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        this.docteurService = new DocteurServiceImp();
        this.departementService = new DepartementServiceImp();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();

        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                List<DocteurDTO> docteurs = docteurService.findAll();
                req.setAttribute("docteurs", docteurs);
                req.getRequestDispatcher("/WEB-INF/views/admin/docteurslist.jsp").forward(req, resp);
            }
            else if (pathInfo.equals("/add")) {
                List<DepartementDTO> departements = departementService.findAll();
                req.setAttribute("departements", departements);
                req.getRequestDispatcher("/WEB-INF/views/admin/docteurform.jsp").forward(req, resp);
            }
            else if (pathInfo.equals("/updat")) {
                String idparam = req.getParameter("id");
                if (idparam != null && !idparam.isEmpty()) {
                    Long id = Long.parseLong(idparam);
                    Optional<DocteurDTO> docteur = docteurService.findById(id);
                    docteur.ifPresent(d -> req.setAttribute("docteur", d));
                }
                List<DepartementDTO> departements = departementService.findAll();
                req.setAttribute("departements", departements);
                req.getRequestDispatcher("/WEB-INF/views/admin/docteurform.jsp").forward(req, resp);
            }
            else if (pathInfo.equals("/delete")) {
                String idparam = req.getParameter("id");
                if (idparam != null && !idparam.isEmpty()) {
                    try {
                        Long id = Long.parseLong(idparam);
                        docteurService.delete(id);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
                resp.sendRedirect(req.getContextPath() + "/admin/docteurs");
            }
        }catch (Exception e){
            e.printStackTrace();
            resp.getWriter().println("Erreur: " + e.getClass().getName() + " - " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        DocteurDTO dto = new DocteurDTO();
        String idparam = req.getParameter("id");

        dto.setNom(req.getParameter("nom"));
        dto.setPrenom(req.getParameter("prenom"));
        dto.setEmail(req.getParameter("email"));
        dto.setSpecialite(req.getParameter("specialite"));

        String departementIdParam = req.getParameter("departementId");
        if (departementIdParam != null && !departementIdParam.isEmpty() && !"0".equals(departementIdParam)) {
            dto.setDepartementId(Long.parseLong(departementIdParam));
        }else {
            dto.setDepartementId(null);
        }

        if (idparam != null && !idparam.isEmpty()) {
            dto.setId(Long.parseLong(idparam));
        }

        System.out.println("Saving doctor: " + dto.getNom() + " " + dto.getPrenom() +
                ", Email: " + dto.getEmail() + ", Dept ID: " + dto.getDepartementId());

        docteurService.save(dto);
        resp.sendRedirect(req.getContextPath() + "/admin/docteurs");
    }
}