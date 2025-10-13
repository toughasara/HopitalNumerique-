package org.hopitalnumerique.repository;

import org.hopitalnumerique.model.Departement;
import org.hopitalnumerique.model.Docteur;

import java.util.List;
import java.util.Map;

public interface DocteurRepository extends BaseRepository<Docteur, Long> {
    Map<Departement, List<Docteur>> getDocteursGroupesParDepartement();
}
