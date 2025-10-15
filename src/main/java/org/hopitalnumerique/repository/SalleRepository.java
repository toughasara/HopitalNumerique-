package org.hopitalnumerique.repository;

import org.hopitalnumerique.model.Salle;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

public interface SalleRepository{

    Optional<Salle> findById(Long id);
    List<Salle> findAll();
    Salle save(Salle entity);
    void delete(Long id);
    List<Salle> findSallesDisponibles(LocalDate date, LocalTime heure);

}
