package org.hopitalnumerique.service;

import org.hopitalnumerique.dto.LoginRequestDTO;
import org.hopitalnumerique.model.Personne;

import java.util.Optional;

public interface AuthService {
    Optional<Personne> authenticate(LoginRequestDTO loginRequest);
    String getDashboardUrl(Personne user);
}
