package org.hopitalnumerique.repository;

import org.hopitalnumerique.model.Personne;

import java.util.Optional;

public interface PersonneRepository extends BaseRepository<Personne, Long>{
    Optional<Personne> findByEmail(String email);
    boolean emailExists(String email);
}
