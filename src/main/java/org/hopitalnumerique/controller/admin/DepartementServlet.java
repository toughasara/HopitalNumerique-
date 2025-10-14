package org.hopitalnumerique.controller.admin;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.hopitalnumerique.dto.DepartementDTO;
import org.hopitalnumerique.service.DepartementService;
import org.hopitalnumerique.service.imp.DepartementServiceImp;

import java.io.IOException;
import java.util.List;
import java.util.Optional;

@WebServlet("/admin/departements/*")
public class DepartementServlet extends HttpServlet {

    private DepartementService departementServiceservice;

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        this.departementServiceservice = new DepartementServiceImp();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")){
                List<DepartementDTO> departements = departementServiceservice.findAll();
                req.setAttribute("departements", departements);
                req.getRequestDispatcher("/WEB-INF/views/admin/departmentslist.jsp").forward(req, resp);
            }

            else if (pathInfo.equals("/add")) {
                req.getRequestDispatcher("/WEB-INF/views/admin/departmentform.jsp").forward(req, resp);
            }

            else if (pathInfo.equals("/updat")) {
                String idparam = req.getParameter("id");
                if (idparam != null && !idparam.isEmpty()){
                    Long id = Long.parseLong(idparam);
                    Optional<DepartementDTO> departement = departementServiceservice.findById(id);
                    departement.ifPresent(d -> req.setAttribute("department", d));
                }
                req.getRequestDispatcher("/WEB-INF/views/admin/departmentform.jsp").forward(req, resp);
            } else if (pathInfo.equals("/delete")) {
                String idparam = req.getParameter("id");
                if (idparam != null && !idparam.isEmpty()){
                    Long id = Long.parseLong(idparam);
                    departementServiceservice.delete(id);
                }
                resp.sendRedirect(req.getContextPath() + "/admin/departements");
            }
        }catch (Exception e){
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Erreur: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        DepartementDTO dto = new DepartementDTO();
        String idparam = req.getParameter("id");
        dto.setNom(req.getParameter("nom"));

        if (idparam != null && !idparam.isEmpty()){
            dto.setId(Long.parseLong(idparam));
        }

        departementServiceservice.save(dto);
        resp.sendRedirect(req.getContextPath() + "/admin/departements");

    }
}
