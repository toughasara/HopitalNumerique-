package org.hopitalnumerique.repository.imp;

import jakarta.persistence.EntityManager;
import org.hopitalnumerique.config.DatabaseConfig;
import org.hopitalnumerique.repository.ConsultationRepository;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

public class ConsultationRepositoryImp implements ConsultationRepository {

    private EntityManager getEntityManager(){
        return DatabaseConfig.getEntityManagerFactory().createEntityManager();
    }

    @Override
    public boolean isCreneauOccupe(Long docteurId, LocalDate date, LocalTime heure) {
        return false;
    }

    @Override
    public List<LocalTime> getCreneauxDisponiblesDocteur(Long docteurId, LocalDate date) {
        EntityManager em = getEntityManager();
        try {
            List<LocalTime> tousLesCreneaux = genererCreneauxJournee();

            List<LocalTime> creneauxOccupes = em.createQuery(
                            "SELECT c.heure FROM Consultation c " +
                                    "WHERE c.docteur.id = :docteurId " +
                                    "AND c.date = :date " +
                                    "AND c.statut != 'ANNULEE'",
                            LocalTime.class)
                    .setParameter("docteurId", docteurId)
                    .setParameter("date", date)
                    .getResultList();

            return tousLesCreneaux.stream()
                    .filter(creneau -> !creneauxOccupes.contains(creneau))
                    .collect(Collectors.toList());
        }finally {
            em.close();
        }
    }

    @Override
    public Optional findById(Object o) {
        return Optional.empty();
    }

    @Override
    public List findAll() {
        return List.of();
    }

    @Override
    public Object save(Object entity) {
        return null;
    }

    @Override
    public void delete(Object o) {

    }

    private List<LocalTime> genererCreneauxJournee() {
        return List.of(
                LocalTime.of(8, 0), LocalTime.of(8, 30),
                LocalTime.of(9, 0), LocalTime.of(9, 30),
                LocalTime.of(10, 0), LocalTime.of(10, 30),
                LocalTime.of(11, 0), LocalTime.of(11, 30),
                LocalTime.of(14, 0), LocalTime.of(14, 30),
                LocalTime.of(15, 0), LocalTime.of(15, 30),
                LocalTime.of(16, 0), LocalTime.of(16, 30)
        );
    }
}
