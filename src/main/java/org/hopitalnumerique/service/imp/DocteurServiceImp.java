package org.hopitalnumerique.service.imp;

import org.hopitalnumerique.model.Departement;
import org.hopitalnumerique.model.Docteur;
import org.hopitalnumerique.repository.DocteurRepository;
import org.hopitalnumerique.repository.imp.DocteurRepositoryImp;
import org.hopitalnumerique.service.DocteurService;

import java.util.List;
import java.util.Map;
import java.util.Optional;

public class DocteurServiceImp implements DocteurService {

    public final DocteurRepository docteurRepository = new DocteurRepositoryImp();

    @Override
    public Optional<Docteur> findById(Long id) {
        return docteurRepository.findById(id);
    }

    @Override
    public List<Docteur> findAll() {
        return List.of();
    }

    @Override
    public Docteur save(Docteur docteur) {
        return null;
    }

    @Override
    public void delete(Long id) {

    }

    @Override
    public Map<Departement, List<Docteur>> getDocteursGroupesParDepartement() {
        return docteurRepository.getDocteursGroupesParDepartement();
    }
}
