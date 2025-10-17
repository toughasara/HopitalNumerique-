package org.hopitalnumerique.repository;

import org.hopitalnumerique.model.Consultation;
import org.hopitalnumerique.model.Patient;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

public interface ConsultationRepository{

    Optional<Consultation> findById(Long id);
    List<Consultation> findAll();
    List<Consultation> findAllByPatient(Long patientId);
    List<Consultation> findByDocteurId(Long docteurId);
    void save(Consultation consultation);
    void delete(Long id);
    boolean isCreneauOccupe(Long docteurId, LocalDate date, LocalTime heure);
    List<LocalTime> getCreneauxDisponiblesDocteur(Long docteurId, LocalDate date);
    List<Consultation> findConsultationsFuturesBySalle(Long salleId);

}
