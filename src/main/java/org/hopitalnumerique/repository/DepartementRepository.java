package org.hopitalnumerique.repository;

import org.hopitalnumerique.model.Departement;

import java.util.List;
import java.util.Optional;

public interface DepartementRepository{

    Optional<Departement> findById(Long id);
    List<Departement> findAll();
    Departement save(Departement entity);
    void delete(Long id);

}
