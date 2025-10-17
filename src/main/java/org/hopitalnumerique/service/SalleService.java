package org.hopitalnumerique.service;

import org.hopitalnumerique.model.Salle;
import java.util.List;
import java.util.Optional;

public interface SalleService {
    List<Salle> findAllSallesActives();
    Optional<Salle> findById(Long id);
    Salle save(Salle salle);
    void desactiverSalle(Long salleId) throws Exception;
    void activerSalle(Long salleId) throws Exception;
    void delete(Long id);
}