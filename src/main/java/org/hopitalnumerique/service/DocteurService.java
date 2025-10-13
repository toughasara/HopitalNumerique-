package org.hopitalnumerique.service;

import org.hopitalnumerique.model.Departement;
import org.hopitalnumerique.model.Docteur;

import java.util.List;
import java.util.Map;
import java.util.Optional;

public interface DocteurService {

    Optional<Docteur> findById(Long id);
    List<Docteur> findAll();
    Docteur save(Docteur docteur);
    void delete(Long id);
    Map<Departement, List<Docteur>> getDocteursGroupesParDepartement();

}
