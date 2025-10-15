package org.hopitalnumerique.repository.imp;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import org.hopitalnumerique.config.DatabaseConfig;
import org.hopitalnumerique.model.Salle;
import org.hopitalnumerique.repository.SalleRepository;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

public class SalleRepositoryImp implements SalleRepository {

    private EntityManager getEntityManager() {
        return DatabaseConfig.getEntityManagerFactory().createEntityManager();
    }


    @Override
    public Optional<Salle> findById(Long id) {
        EntityManager em = getEntityManager();
        try {
            Salle salle = em.find(Salle.class, id);
            return Optional.ofNullable(salle);
        }finally {
            em.close();
        }
    }

    @Override
    public List<Salle> findAll() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("select s from Salle s order by s.nomSalle", Salle.class)
                    .getResultList();
        }finally {
            em.close();
        }
    }

    @Override
    public Salle save(Salle salle) {
        EntityManager em = getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Salle saved = em.merge(salle);
            tx.commit();
            return saved;
        }catch (Exception e){
            tx.rollback();
            throw new RuntimeException("erreur sauvegarde salle", e);
        }finally {
            em.close();
        }
    }

    @Override
    public void delete(Long id) {
        EntityManager em = getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Salle salleDeleted = em.find(Salle.class, id);
            if (salleDeleted != null){
                em.remove(salleDeleted);
            }
            tx.commit();
        }catch (Exception e){
            tx.rollback();
            throw new RuntimeException("erreur supprimer salle", e);
        }finally {
            em.close();
        }
    }

    @Override
    public List<Salle> findSallesDisponibles(LocalDate date, LocalTime heure) {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT s FROM Salle s WHERE s.id NOT IN (" +
                                    "SELECT c.salle.id FROM Consultation c " +
                                    "WHERE c.date = :date AND c.heure = :heure " +
                                    "AND c.statut != 'ANNULEE'" +
                                    ")", Salle.class)
                    .setParameter("date", date)
                    .setParameter("heure", heure)
                    .getResultList();
        }finally {
            em.close();
        }
    }
}
