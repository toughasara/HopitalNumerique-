package org.hopitalnumerique.repository.imp;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import org.hopitalnumerique.config.DatabaseConfig;
import org.hopitalnumerique.model.Consultation;
import org.hopitalnumerique.model.Patient;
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
        EntityManager em = getEntityManager();
        try {
            Long count = em.createQuery(
                            "SELECT COUNT(c) FROM Consultation c " +
                                    "WHERE c.docteur.id = :docteurId " +
                                    "AND c.date = :date " +
                                    "AND c.heure = :heure " +
                                    "AND c.statut != 'ANNULEE'", Long.class)
                    .setParameter("docteurId", docteurId)
                    .setParameter("date", date)
                    .setParameter("heure", heure)
                    .getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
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
    public Optional<Consultation> findById(Long id) {
        EntityManager em = getEntityManager();
        try {
            Consultation consultation = em.find(Consultation.class, id);
            return Optional.ofNullable(consultation);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Consultation> findAll() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("SELECT c FROM Consultation c ORDER BY c.date DESC, c.heure DESC", Consultation.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Consultation> findAllByPatient(Long patientId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT c FROM Consultation c " +
                                    "LEFT JOIN FETCH c.docteur d " +
                                    "LEFT JOIN FETCH c.salle " +
                                    "WHERE c.patient.id = :patientId " +
                                    "AND c.statut != 'ANNULEE'" +
                                    "ORDER BY c.date DESC, c.heure DESC",
                            Consultation.class)
                    .setParameter("patientId", patientId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Consultation> findByDocteurId(Long docteurId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT c FROM Consultation c " +
                                    "LEFT JOIN FETCH c.docteur d " +
                                    "LEFT JOIN FETCH c.patient p " +
                                    "LEFT JOIN FETCH c.salle " +
                                    "WHERE c.docteur.id = :docteurId " +
                                    "AND c.statut != 'ANNULEE' " +
                                    "ORDER BY c.date DESC, c.heure DESC",
                            Consultation.class)
                    .setParameter("docteurId", docteurId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public void save(Consultation consultation) {
        EntityManager em = getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Consultation saved;
            if (consultation.getId() == null) {
                em.persist(consultation);
                saved = consultation;
            } else {
                saved = em.merge(consultation);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            throw new RuntimeException("erreur sauvegarde consultation", e);
        } finally {
            em.close();
        }
    }

    @Override
    public void delete(Long id) {
        EntityManager em = getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Consultation consultation = em.find(Consultation.class, id);
            if (consultation != null) {
                em.remove(consultation);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            throw new RuntimeException("erreur suppression consultation", e);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Consultation> findConsultationsFuturesBySalle(Long salleId) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT c FROM Consultation c " +
                                    "WHERE c.salle.id = :salleId " +
                                    "AND (c.date > CURRENT_DATE OR (c.date = CURRENT_DATE AND c.heure >= CURRENT_TIME)) " +
                                    "AND c.statut IN ('RESERVEE', 'VALIDEE')",
                            Consultation.class)
                    .setParameter("salleId", salleId)
                    .getResultList();
        } finally {
            em.close();
        }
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
