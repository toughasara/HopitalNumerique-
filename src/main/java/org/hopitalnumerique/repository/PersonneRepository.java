package org.hopitalnumerique.repository;

import org.hopitalnumerique.model.Personne;

import java.util.Optional;

public interface PersonneRepository {
    Optional<Personne> findByEmail(String email);
    boolean emailExists(String email);
    void save(Personne personne);
}
