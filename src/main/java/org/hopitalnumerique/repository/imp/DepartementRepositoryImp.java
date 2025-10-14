package org.hopitalnumerique.repository.imp;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import org.hopitalnumerique.config.DatabaseConfig;
import org.hopitalnumerique.model.Departement;
import org.hopitalnumerique.repository.DepartementRepository;

import java.util.List;
import java.util.Optional;

public class DepartementRepositoryImp implements DepartementRepository {

    private EntityManager getEntityManager() {
        return DatabaseConfig.getEntityManagerFactory().createEntityManager();
    }

    @Override
    public Optional<Departement> findById(Long id) {
        EntityManager em = getEntityManager();
        try {
            Departement departement = em.find(Departement.class, id);
            return Optional.ofNullable(departement);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Departement> findAll() {
        EntityManager em = getEntityManager();
        try {
            TypedQuery<Departement> query = em.createQuery("SELECT d FROM Departement d order by d.nom", Departement.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Departement save(Departement departement) {
        EntityManager em = getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();

            Departement saved;
            if (departement.getId() == null) {
                em.persist(departement);
                saved = departement;
            } else {
                saved = em.merge(departement);
            }

            tx.commit();
            return saved;
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            throw new RuntimeException("erreur sauvegard département", e);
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
            Departement departement = em.find(Departement.class, id);
            if (departement != null) {
                em.remove(departement);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw new RuntimeException("erreur suppression département", e);
        } finally {
            em.close();
        }
    }

}