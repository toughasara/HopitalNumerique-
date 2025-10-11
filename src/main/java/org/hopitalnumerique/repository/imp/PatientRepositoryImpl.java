package org.hopitalnumerique.repository.imp;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import org.hopitalnumerique.config.DatabaseConfig;
import org.hopitalnumerique.model.Patient;
import org.hopitalnumerique.repository.PatientRepository;

import java.util.List;
import java.util.Optional;

public class PatientRepositoryImpl implements PatientRepository {

    private EntityManager getEntityManager() {
        return DatabaseConfig.getEntityManagerFactory().createEntityManager();
    }

    @Override
    public Optional<Patient> findById(Long id) {
        EntityManager em = getEntityManager();
        try {
            Patient patient = em.find(Patient.class, id);
            return Optional.ofNullable(patient);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Patient> findAll() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("SELECT p FROM Patient p ORDER BY p.nom, p.prenom", Patient.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Patient save(Patient patient) {
        EntityManager em = getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Patient saved = em.merge(patient);
            tx.commit();
            return saved;
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            throw new RuntimeException("erreur sauvegarde patient: " + e.getMessage(), e);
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
            Patient patient = em.find(Patient.class, id);
            if (patient != null) {
                em.remove(patient);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            throw new RuntimeException("erreur suppression patient: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }
}
