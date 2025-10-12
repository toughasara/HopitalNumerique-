package org.hopitalnumerique.repository.imp;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import org.hopitalnumerique.config.DatabaseConfig;
import org.hopitalnumerique.model.Personne;
import org.hopitalnumerique.repository.PersonneRepository;

import java.util.List;
import java.util.Optional;

public class PersonneRepositoryImp implements PersonneRepository {

    private EntityManager getEntityManager() {
        return DatabaseConfig.getEntityManagerFactory().createEntityManager();
    }

    @Override
    public Optional<Personne> findById(Long id) {
       EntityManager em = getEntityManager();
        try {
            Personne personne = em.find(Personne.class, id);
            return Optional.ofNullable(personne);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Personne> findAll() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery("SELECT p FROM Personne p ORDER BY p.nom, p.prenom", Personne.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Personne save(Personne personne){
        EntityManager em = getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try (em) {
            tx.begin();
            Personne saved = em.merge(personne);
            tx.commit();
            return saved;
        } catch (Exception e) {
            if (tx.isActive()) {
                tx.rollback();
            }
            throw new RuntimeException("erreur sauvegarde personne :" + e.getMessage(), e);
        }
        finally {
            em.close();
        }
    }

    @Override
    public void delete(Long id) {
        EntityManager em = getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try (em) {
            tx.begin();
            Personne personne = em.find(Personne.class, id);
            if (personne != null) {
                em.remove(personne);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx.isActive()) tx.rollback();
            throw new RuntimeException("Erreur suppression personne: " + e.getMessage(), e);
        } finally {
            em.close();
        }
    }

    @Override
    public Optional<Personne> findByEmail(String email){
        EntityManager em = getEntityManager();
        try (em) {
            List<Personne> result = em.createQuery("SELECT p FROM Personne p WHERE p.email = :email", Personne.class)
                    .setParameter("email", email.toLowerCase().trim())
                    .getResultList();
            return result.isEmpty() ? Optional.empty() : Optional.of(result.get(0));
        }  catch (Exception e) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }

    @Override
    public boolean emailExists(String email){
        EntityManager em = getEntityManager();
        try (em) {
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
}
