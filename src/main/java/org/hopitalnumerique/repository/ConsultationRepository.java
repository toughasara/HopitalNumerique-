package org.hopitalnumerique.repository;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

public interface ConsultationRepository extends BaseRepository{

    boolean isCreneauOccupe(Long docteurId, LocalDate date, LocalTime heure);
    List<LocalTime> getCreneauxDisponiblesDocteur(Long docteurId, LocalDate date);

}
