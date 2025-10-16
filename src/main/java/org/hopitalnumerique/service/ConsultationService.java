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
    void creerConsultation(Long docteurId, Long patientId, LocalDate date, LocalTime heure, String motif) throws Exception;
    Optional<Consultation> findById(Long id);
    List<Consultation> findAll();
    List<Consultation> findAllByPatient(Long patientId);
    void annulerConsultation(Long consultationId, Long patientId) throws Exception;
    List<Consultation> findConsultationsByDocteur(Long docteurId);
    void accepterConsultation(Long consultationId, Long docteurId) throws Exception;
    void refuserConsultation(Long consultationId, Long docteurId) throws Exception;
    void terminerConsultation(Long consultationId, Long docteurId, String compteRendu) throws Exception;
    void save(Consultation consultation);
    void delete(Long id);

}
