package org.hopitalnumerique.service;

import org.hopitalnumerique.dto.DocteurDTO;
import org.hopitalnumerique.model.Departement;
import org.hopitalnumerique.model.Docteur;

import java.util.List;
import java.util.Map;
import java.util.Optional;

public interface DocteurService {

    Optional<DocteurDTO> findById(Long id);
    List<DocteurDTO> findAll();
    void save(DocteurDTO dto);
    void delete(Long id);
    Map<Departement, List<Docteur>> getDocteursGroupesParDepartement();
    List<DocteurDTO> findByDepartement(Long departementId);

}
