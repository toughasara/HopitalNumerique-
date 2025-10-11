package org.hopitalnumerique.service.imp;

import org.hopitalnumerique.config.SecurityConfig;
import org.hopitalnumerique.dto.LoginRequestDTO;
import org.hopitalnumerique.model.Personne;
import org.hopitalnumerique.repository.PersonneRepository;
import org.hopitalnumerique.repository.imp.PersonneRepositoryImp;
import org.hopitalnumerique.service.AuthService;
import org.hopitalnumerique.util.PasswordUtil;

import java.util.Optional;

public class AuthServiceImp implements AuthService {
    private PersonneRepository personneRepository = new PersonneRepositoryImp();

    @Override
    public Optional<Personne> authenticate(LoginRequestDTO loginRequest) {
        if (!loginRequest.isValid()){
            throw new IllegalArgumentException("email et mot de passe requis");
        }

        Optional<Personne> personneOptional = personneRepository.findByEmail(loginRequest.getEmail());

        if (personneOptional.isPresent()){
            Personne personne = personneOptional.get();
            if (PasswordUtil.checkPassword(loginRequest.getPassword(), personne.getMotDePasse())){
                return Optional.of(personne);
            }
        }

        return Optional.empty();
    }

    @Override
    public String getDashboardUrl(Personne user) {
        return SecurityConfig.getDefaultSuccessUrl(user.getRole());
    }
}
