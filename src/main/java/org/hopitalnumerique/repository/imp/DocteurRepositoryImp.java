package org.hopitalnumerique.repository.imp;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import org.hopitalnumerique.config.DatabaseConfig;
import org.hopitalnumerique.model.Departement;
import org.hopitalnumerique.model.Docteur;
import org.hopitalnumerique.model.Patient;
import org.hopitalnumerique.repository.DocteurRepository;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

public class DocteurRepositoryImp implements DocteurRepository {

    private EntityManager getEntityManager(){
        return DatabaseConfig.getEntityManagerFactory().createEntityManager();
    }

    @Override
    public Optional<Docteur> findById(Long id) {
        EntityManager em = getEntityManager();
        try {
            Docteur docteur = em.createQuery(
                            "SELECT d FROM Docteur d " +
                                    "LEFT JOIN FETCH d.departement " +
                                    "WHERE d.id = :id", Docteur.class)
                    .setParameter("id", id)
                    .getSingleResult();
            return Optional.ofNullable(docteur);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Docteur> findAll() {
        EntityManager em = getEntityManager();
        try {
            return em.createQuery(
                            "SELECT d FROM Docteur d " +
                                    "LEFT JOIN FETCH d.departement " +
                                    "ORDER BY d.nom, d.prenom", Docteur.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Docteur save(Docteur docteur) {
        EntityManager em = getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();

            Docteur saved;
            if (docteur.getId() == null) {
                em.persist(docteur);
                saved = docteur;
            } else {
                saved = em.merge(docteur);
            }

            tx.commit();
            return saved;
        }catch (Exception e){
            if (tx.isActive()) tx.rollback();
            throw new RuntimeException("erreur sauvegarde docteur" + e.getMessage(), e);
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
            Docteur docteur = em.find(Docteur.class, id);
            if (docteur != null){
                em.remove(docteur);
            }
            tx.commit();
        }catch (Exception e){
            if (tx.isActive()) tx.rollback();
            throw new RuntimeException("erreur suppression docteur" + e.getMessage(), e);
        }finally {
            em.close();
        }
    }

    @Override
    public Map<Departement, List<Docteur>> getDocteursGroupesParDepartement(){
        EntityManager em = getEntityManager();
        try {
            List<Docteur> docteurs = em.createQuery(
                                 "SELECT d FROM Docteur d " +
                                    "LEFT JOIN FETCH d.departement " +
                                    "WHERE d.departement IS NOT NULL " +
                                    "ORDER BY d.departement.nom, d.nom, d.prenom", Docteur.class)
                    .getResultList();

            return docteurs.stream()
                    .collect(Collectors.groupingBy(
                            docteur -> docteur.getDepartement(),
                            LinkedHashMap::new,
                            Collectors.toList()
                    ));
        }catch (Exception e){
            throw new RuntimeException("erreur lorsque de recupération des docteurs" + e.getMessage(), e);
        }finally {
            em.close();
        }
    }
}
