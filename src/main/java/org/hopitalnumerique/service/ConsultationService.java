package org.hopitalnumerique.service;

import jakarta.persistence.EntityManager;
import org.hopitalnumerique.config.DatabaseConfig;
import org.hopitalnumerique.model.Consultation;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

public interface ConsultationService {

    boolean isCreneauOccupe(Long docteurId, LocalDate date, LocalTime heure);
    Map<String, Object> getCreneauxDisponiblesDocteur(Long docteurId, LocalDate date);
    Optional<Consultation> findById(Long id);
    List<LocalTime> findAll();
    Consultation save(Consultation consultation);
    void delete(Object o);
}
