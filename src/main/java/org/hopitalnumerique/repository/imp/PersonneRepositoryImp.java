package org.hopitalnumerique.repository.imp;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import org.hopitalnumerique.config.DatabaseConfig;
import org.hopitalnumerique.model.Personne;
import org.hopitalnumerique.repository.PersonneRepository;

import java.util.Optional;

public class PersonneRepositoryImp implements PersonneRepository {

    @Override
    public Optional<Personne> findByEmail(String email){
        EntityManager em = DatabaseConfig.getEntityManagerFactory().createEntityManager();
        try {
            Personne personne = em.createNamedQuery("SELECT p FROM Personne p WHERE p.email = :email", Personne.class)
                    .setParameter("email", email.toLowerCase().trim())
                    .getSingleResult();
            return Optional.of(personne);
        }catch (Exception e){
            return Optional.empty();
        }finally {
            em.close();
        }
    }

    @Override
    public boolean emailExists(String email){
        EntityManager em = DatabaseConfig.getEntityManagerFactory().createEntityManager();
        try {
            Long count = em.createQuery("SELECT COUNT(p) FROM Personne p WHERE p.email = :email", Long.class)
                    .setParameter("email", email.toLowerCase().trim())
                    .getSingleResult();
            return count > 0;
        }catch (Exception e){
            return false;
        }finally {
            em.close();
        }
    }

    @Override
    public void save(Personne personne){
        EntityManager em = DatabaseConfig.getEntityManagerFactory().createEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(personne);
            tx.commit();
        }catch (Exception e){
            if (tx.isActive()){
                tx.rollback();
            }
            throw new RuntimeException("erreur sauvegarde personne :" + e.getMessage(), e);
        }finally {
            em.close();
        }
    }
}
